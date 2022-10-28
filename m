From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Fri, 28 Oct 2022 17:56:03 +0000
Message-ID: <198311.rc1008315729@nixpkgs.nixlore.dev>
In-Reply-To: <198311.patch.bd5a9a3903ff@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev> <198311.patch.bd5a9a3903ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#discussion_r1008315729
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -70,13 +70,17 @@ in {
>  
>          # Target platform
>          rustTarget = ''
> -          [target."${rust.toRustTarget stdenv.buildPlatform}"]
> +          [host."${rust.toRustTarget stdenv.buildPlatform}"]

Do we need to specify the triple here, or can we just do `[host]`?
