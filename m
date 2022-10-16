From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-espflash: fix build on darwin
Date: Sun, 16 Oct 2022 02:35:28 +0000
Message-ID: <196221.rc996378477@nixpkgs.nixlore.dev>
In-Reply-To: <196221.rc996376982@nixpkgs.nixlore.dev>
References: <196221@nixpkgs.nixlore.dev> <196221.rc996376982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196221#discussion_r996378477
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-espflash/default.nix b/pkgs/development/tools/rust/cargo-espflash/default.nix
> @@ -15,8 +15,10 @@ rustPlatform.buildRustPackage rec {
>      pkg-config
>    ];
>  
> -  buildInputs = [
> +  buildInputs = lib.optionals stdenv.isLinux [

Yeah but if you override rustPlatform, that doesn't override stdenv. Not an issue for a mere platform check for darwin but it doesn't feel clean.
