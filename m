From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.*: Bump to newer commit
Date: Tue, 11 Jan 2022 09:39:26 +0000
Message-ID: <154465.rc781961389@nixpkgs.nixlore.dev>
In-Reply-To: <154465.patch.4badff49fda9@nixpkgs.nixlore.dev>
References: <154465@nixpkgs.nixlore.dev> <154465.patch.4badff49fda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154465#discussion_r781961389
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

Can we maybe generalize this `runCommand` thing and replace it with some kind of function (passed in from the top level) which gets a dir and a list of extra paths?

I don't think we can use filterSource for this sadly though.
