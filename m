From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: use upstream systemd service config.
Date: Sun, 01 Nov 2020 00:48:53 +0000
Message-ID: <102202.c720008990@nixpkgs.nixlore.dev>
In-Reply-To: <102202@nixpkgs.nixlore.dev>
References: <102202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102202#issuecomment-720008990
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an example of a module that reuses an upstream service config that I can pull from?

Certainly. I recently switched [dnsdist](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/dnsdist.nix) over to use the upstream service.

A couple points to note:
- there is a bug in NixOS currently so you'll have to include `wantedBy = [ "multi-user.target" ];` in your module
- `tailscale` upstream should better package their software to not include hard coded paths, but instead utilize the install prefix from the build system
- until upstream has corrected the hard coded path it is easy enough to override `ExecStart` - just be sure to include an empty element in the list to erase all previous entries (see `systemd` docs on `ExecStart` if you're not familiar) like so: `ExecStart = [ ”” "${pkgs.tailscale}/bin/tailscale --state=/var/lib/tailscale/tailscaled.state --socket=/run/tailscale/tailscaled.sock --port $PORT $FLAGS ]` (and make sure you set `systemd.services.tailscale.environment.PORT = toString cfg.port;`)
- if you want to improve the `systemd` unit the **best** place to do that is upstream (though doing it in the module can be acceptable as well)

It looks relatively straight forward to use the upstream unit, but if you run into any issues I would be more than happy to help.
