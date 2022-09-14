From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.cargo: fix build
Date: Wed, 14 Sep 2022 09:00:59 +0000
Message-ID: <190796.rc970525687@nixpkgs.nixlore.dev>
In-Reply-To: <190796.rc968152695@nixpkgs.nixlore.dev>
References: <190796@nixpkgs.nixlore.dev> <190796.rc968152695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190796#discussion_r970525687
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -136,6 +136,9 @@ in stdenv.mkDerivation rec {
>  
>      # Useful debugging parameter
>      # export VERBOSE=1
> +
> +    substituteInPlace compiler/rustc_target/src/spec/linux_musl_base.rs \

Actually I don't think it's necessary. Most people who do this kind of stuff manually will use rustup.
