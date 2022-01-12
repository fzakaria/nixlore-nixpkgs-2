From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.*: Bump to newer commit
Date: Wed, 12 Jan 2022 22:08:23 +0000
Message-ID: <154465.rc783479655@nixpkgs.nixlore.dev>
In-Reply-To: <154465.rc781961389@nixpkgs.nixlore.dev>
References: <154465@nixpkgs.nixlore.dev> <154465.rc781961389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154465#discussion_r783479655
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/libcxx/default.nix b/pkgs/development/compilers/llvm/git/libcxx/default.nix
> @@ -10,12 +12,26 @@
> [...]
>  stdenv.mkDerivation rec {
> -  pname = if headersOnly then "cxx-headers" else "libcxx";
> +  pname = basename + lib.optionalString headersOnly "-headers";
>    inherit version;
>  
> -  inherit src;
> -  sourceRoot = "source/libcxx";
> +  src = runCommand "${pname}-src-${version}" {} ''

Yeah, that looks right!
