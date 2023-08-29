From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: Add support for systemd-resolved
Date: Tue, 29 Aug 2023 22:57:59 +0000
Message-ID: <242371.c1698250391@nixpkgs.nixlore.dev>
In-Reply-To: <242371@nixpkgs.nixlore.dev>
References: <242371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242371#issuecomment-1698250391
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, @KFearsoff! I dug into the configuration file approach, and here's what I've learned:

- I'm not sure yet if we'll still need to add `systemd` to our `buildInputs`. I see a number of build-time checks of `HAVE_SYSTEM` (such as [this code in `openvpn3-admin init-config`](https://github.com/OpenVPN/openvpn3-linux/blob/v20/src/ovpn3cli/commands/init-config.cpp#L269)).
- [The docs](https://github.com/OpenVPN/openvpn3-linux/blob/v20/docs/man/openvpn3-service-netcfg.8.rst.in#L139) on the configuration file(s) are somewhat incomplete (they don't say exactly which files to edit in `@OPENVPN_STATEDIR@`, for instance). I found that running `sudo openvpn3-admin init-config` is a good way to figure out exactly what config files it expects. It even turns out that the `init-config` command is smart enough to [detect when you're running on a system with systemd-resolved](https://github.com/OpenVPN/openvpn3-linux/blob/v20/src/ovpn3cli/commands/init-config.cpp#L269-L289) and to set up a config file accordingly. The [changelog here](https://gitlab.com/openvpn/openvpn3-linux/-/tags/v20) even says that this tool is intended to be used by packaging scripts for various distros, but unfortunately, I don't think it's possible to leverage it on nix.
- As far as I can tell, `OPENVPN_STATEDIR` is a build-time constant. So, it's challenging to change without triggered a rebuild of openvpn3. (If you dig through the code, you'll find various cli flags to set the state dir ([such as these cli params for the `openvpn3-service-netcfg` command](https://github.com/OpenVPN/openvpn3-linux/blob/v20/src/netcfg/openvpn3-service-netcfg.cpp#L362-L366)), but we don't control those entrypoints, they're controlled by dbus services files like [`src/service-autostart/net.openvpn.v3.netcfg.service.in`](https://github.com/OpenVPN/openvpn3-linux/blob/v20/src/service-autostart/net.openvpn.v3.netcfg.service.in#L12), which hardcode the `@OPENVPN_STATEDIR@` build-time constant.)

tl;dr: I believe you are right that this can be accomplished with a config file. However, pointing openvpn3 at that config file is a bit trickier.

- We could modify [pkgs/tools/networking/openvpn3/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/openvpn3/default.nix) to override the `OPENVPN_STATEDIR` build time parameter, but that would force a rebuild of all of openvpn3.
- We could potentially accomplish this with a wrapper derivation where we carefully tweak just the various dbus service files. Searching their repo for [occurrences of `OPENVPN_STATEDIR`](https://github.com/search?q=repo%3AOpenVPN%2Fopenvpn3-linux%20OPENVPN_STATEDIR&type=code) leads me to think that this might actually be possible, it looks like the relevant files are just plaintext: [src/service-autostart/net.openvpn.v3.log.service.in](https://github.com/OpenVPN/openvpn3-linux/blob/90b07a2e816e644c36d1707a9bd4d74244cf210a/src/service-autostart/net.openvpn.v3.log.service.in#L9), [src/service-autostart/net.openvpn.v3.netcfg.service.in](https://github.com/OpenVPN/openvpn3-linux/blob/90b07a2e816e644c36d1707a9bd4d74244cf210a/src/service-autostart/net.openvpn.v3.netcfg.service.in#L9), and [src/service-autostart/net.openvpn.v3.configuration.service.in](https://github.com/OpenVPN/openvpn3-linux/blob/90b07a2e816e644c36d1707a9bd4d74244cf210a/src/service-autostart/net.openvpn.v3.configuration.service.in#L9).
  - That said, this would break if they add more references to `@OPENVPN_STATEDIR@`, and would become impossible if they started embedding it into the c/cpp code.

> This seems like an overly heavy way to do it

Given what I learned from digging into the config file, I suspect the diff currently in this PR (overriding the `DEFAULT_DNS_RESOLVER` build-time flag) is the cleanest way of accomplishing this.

What exactly do you mean by "overly heavy"? Do we want a solution that doesn't involve recompiling openvpn3, even if involves a bit more messiness in terms of the nix code/patches we maintain?
