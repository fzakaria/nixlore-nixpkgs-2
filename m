From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: prevent SSE2 instructions in i686 output
Date: Fri, 09 Apr 2021 19:58:02 +0000
Message-ID: <118917.rc610874403@nixpkgs.nixlore.dev>
In-Reply-To: <118917.patch.ec6f1020e589@nixpkgs.nixlore.dev>
References: <118917@nixpkgs.nixlore.dev> <118917.patch.ec6f1020e589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118917#discussion_r610874403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -125,6 +125,10 @@ in stdenv.mkDerivation rec {
>  
>      # Useful debugging parameter
>      # export VERBOSE=1
> +  '' + optionalString stdenv.targetPlatform.isx86_32 ''
> +    # From Arch: prevent SSE2 instructions in i686 output
> +    sed -i "s/pentium4/pentium3/g" vendor/rustc-ap-rustc_target/src/spec/i686_unknown_linux_gnu.rs
> +    sed -i "s/pentium4/pentium3/g" compiler/rustc_target/src/spec/i686_unknown_linux_gnu.rs

This is unlikely to change but if it does substituteInPlace would print a warning instead of silenting failing.
