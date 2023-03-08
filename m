From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: add aarch64-linux support
Date: Wed, 08 Mar 2023 00:31:57 +0000
Message-ID: <220001.rc1128794568@nixpkgs.nixlore.dev>
In-Reply-To: <220001.patch.3e5f408e735a@nixpkgs.nixlore.dev>
References: <220001@nixpkgs.nixlore.dev> <220001.patch.3e5f408e735a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220001#discussion_r1128794568
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -71,7 +77,7 @@ in stdenv.mkDerivation (finalAttrs: rec {
>  
>    sourceRoot = "${dirname}${lib.optionalString stdenv.isDarwin ".app"}";
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform.system != "aarch64-linux";

If it builds and runs on Linux/arm64, why don't the tests work?
