From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.*: Bump to newer commit
Date: Tue, 11 Jan 2022 18:47:56 +0000
Message-ID: <154465.rc782435157@nixpkgs.nixlore.dev>
In-Reply-To: <154465.rc781961389@nixpkgs.nixlore.dev>
References: <154465@nixpkgs.nixlore.dev> <154465.rc781961389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154465#discussion_r782435157
X-GitHub-Login: Ericson2314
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

Yeah I think that would be good, just didn't do it yet. I did something similar in https://github.com/NixOS/nixpkgs/pull/82131 i should perhaps pull out.
