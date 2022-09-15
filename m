From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.cargo: fix build
Date: Thu, 15 Sep 2022 18:20:47 +0000
Message-ID: <190796.rc972299944@nixpkgs.nixlore.dev>
In-Reply-To: <190796.rc968152695@nixpkgs.nixlore.dev>
References: <190796@nixpkgs.nixlore.dev> <190796.rc968152695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190796#discussion_r972299944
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

> But I think it should be stdenv.targetPlatform so it's correct when building a musl cross compiler.

Not sure about this. When the compiler is a cross-compiler from glibc to musl, the build.rs scripts will also run on glibc and this setting does not matter.
If I remember correctly what hostPlatform and targetPlatform are...

For example, targetPlatform.isMusl would be true for pkgsStatic.buildPackages.rustc, even though the change is not needed there?

Or the opposite, if we are building a cross-compiler from musl to glibc, targetPlatform.isMusl will be false, but it _should_ still apply the change because the build.rs will be run with musl.
