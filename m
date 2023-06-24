From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Sat, 24 Jun 2023 18:09:09 +0000
Message-ID: <238357.rc1240912022@nixpkgs.nixlore.dev>
In-Reply-To: <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1240912022
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
> @@ -1,9 +1,13 @@
>  { lib
>  , newScope
> +, make-minimal-bootstrap-sources
>  }:
>  
>  lib.makeScope newScope (self: with self; {
> -  inherit (import ./bootstrap-sources.nix) version hex0-seed src;
> +  inherit (import ./bootstrap-sources.nix { inherit make-minimal-bootstrap-sources; })

I suppose if we remove `make-minimal-bootstrap-sources` from above as @emilytrau suggests then we need to use `self.callPackage` here, right? Sounds good to me.
