From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Fri, 21 May 2021 13:41:03 +0000
Message-ID: <123841.c845958382@nixpkgs.nixlore.dev>
In-Reply-To: <123841@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#issuecomment-845958382
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some way the `networkSocket` option can allow for a different proxy, defaulting to `ghostunnel`, so we can have the best of both worlds (sane defaults and optionality with respect to the choice of proxy)?

That's possible. You could even use the module system's type merging to make it open for extension. I'd lay it out as follows:

 - `podman-network-socket.nix`, declaring the options, including a new `enum` option `virtualization.podman.networkSocket.server`
 - `podman-network-socket-ghostunnel.nix`, extending the `server` type with `"ghostunnel"` and conditionally providing the implementation. `mkIf (cfg.server == "ghostunnel")` etc.

Providing other server integrations will be a matter of adding another module similar to the `-ghostunnel.nix` one.

If that sounds ok to you, I'll implement it that way.
