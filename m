From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.cargo: fix build
Date: Wed, 14 Sep 2022 20:35:36 +0000
Message-ID: <190796.rc971270933@nixpkgs.nixlore.dev>
In-Reply-To: <190796.rc968152695@nixpkgs.nixlore.dev>
References: <190796@nixpkgs.nixlore.dev> <190796.rc968152695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190796#discussion_r971270933
X-GitHub-Login: alyssais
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

I think it's a good idea not to change the upstream behaviour where a user hasn't explicitly requested it, so I'm going to make this change.  But I think it should be `stdenv.targetPlatform` so it's correct when building a musl cross compiler.
