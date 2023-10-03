From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: generate bootstrap tools for musl
Date: Tue, 03 Oct 2023 14:32:27 +0000
Message-ID: <258564.rc1344210457@nixpkgs.nixlore.dev>
In-Reply-To: <258564@nixpkgs.nixlore.dev>
References: <258564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258564#discussion_r1344210457
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -77,36 +77,37 @@ let
> [...]
>  
> -      tarball = config.system.build.tarball;
> +      tarball = nixosConfig.system.build.tarball;
>  
>      in
>        tarball //
>          { meta = {
> -            description = "NixOS system tarball for ${system} - ${stdenv.hostPlatform.linux-kernel.name}";

Is this `stdenv` still in scope?
