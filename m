From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Fri, 21 May 2021 12:44:37 +0000
Message-ID: <123841.rc636888478@nixpkgs.nixlore.dev>
In-Reply-To: <123841.rc636651832@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev> <123841.rc636651832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#discussion_r636888478
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -111,14 +184,50 @@ in
> [...]
> +        '') ];
> +
> +      systemd.tmpfiles.rules =
> +        lib.optionals cfg.dockerSocket.enable [
> +          "L! /run/docker.sock - - - - /run/podman/podman.sock"
> +        ];
> +
> +      services.ghostunnel = lib.mkIf cfg.networkSocket.enable {

> Why is the `ghostunnel` stuff here

Good point. I've moved it into a separate module and it's much cleaner now.
I've also added myself as a maintainer there.

> and in the test

I'm a hesitant to split the tests up further, because of the VM startup overhead. I'm not too concerned about Hydra (It's like 10 to 20 seconds perhaps) but about running the tests locally.
I did create a new test for the socket-based compatibility stuff, because the "core" podman tests in `nixosTests.podman` must work without the compatibility stuff.

> seems odd to add have the implementation of a specific proxy in the podman module. Can't it live somewhere else?

Having a module make an implementation choice isn't anything new. For instance, we have acme modules and options that are implemented by the `lego` client. In other words, it's ok for a module to be opinionated. I don't care about the choice of TLS server and I don't think swapping it out would cause any issues.
