From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-espflash: fix build on darwin
Date: Sun, 16 Oct 2022 02:13:55 +0000
Message-ID: <196221.rc996376982@nixpkgs.nixlore.dev>
In-Reply-To: <196221.patch.7345d52e875d@nixpkgs.nixlore.dev>
References: <196221@nixpkgs.nixlore.dev> <196221.patch.7345d52e875d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196221#discussion_r996376982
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

Hm, it feels a little "unclean" to introduce a second stdenv in a rust build. It's only used for platform checks of course but still.

Perhaps you could instead derive it from `rustPlatform.rust.rustc.stdenv` but I'm not sure that's better.
