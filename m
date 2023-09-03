From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: Add support for systemd-resolved
Date: Sun, 03 Sep 2023 10:13:16 +0000
Message-ID: <242371.c1704093223@nixpkgs.nixlore.dev>
In-Reply-To: <242371@nixpkgs.nixlore.dev>
References: <242371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242371#issuecomment-1704093223
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see a number of build-time checks of `HAVE_SYSTEM` (such as [this code in `openvpn3-admin init-config`](https://github.com/OpenVPN/openvpn3-linux/blob/v20/src/ovpn3cli/commands/init-config.cpp#L269)).

Uhh, this seems bad. Seems like OpenVPN3 wants some thing called `libsystemd-dev` on Ubuntu to be built with resolved support. I *think* we have systemd support already built-in, but I'll have to ask around on Matrix how the stuff that links to systemd is usually built. In the while, do you mind checking if current OpenVPN3 is built with resolved support already?

> The [changelog here](https://gitlab.com/openvpn/openvpn3-linux/-/tags/v20) even says that this tool is intended to be used by packaging scripts for various distros, but unfortunately, I don't think it's possible to leverage it on nix.

I guess we could run it as a `ExecStartPre` on NixOS? Actually, since it's a dbus service, it won't work... But maybe we can do some kind of a one-shot service that would create the config file. Just thinking out load here.

> Given what I learned from digging into the config file, I suspect the diff currently in this PR (overriding the `DEFAULT_DNS_RESOLVER` build-time flag) is the cleanest way of accomplishing this.

Yes, I see how that works now. Your breakdown was perfect! I now also think that's the cleanest way to do it, if we don't go with the oneshot systemd service. I'll investigate if it's a sane way to do it and also see if we actually need to add `systemd` to the package dependencies, and come back with the results!
