From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:41:09 +0000
Message-ID: <169232.rc852762474@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852733732@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852733732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852762474
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -50,6 +54,10 @@ stdenv.mkDerivation rec {
>    sourceRoot = "CPP/7zip/Bundles/Alone2";
>  
>    makeFlags =
> +    [
> +      "CC=${stdenv.cc.targetPrefix}cc"

BTW, if `CROSS_COMPILE` adds the prefix to the compiler, setting it alone wouldn't work. We would also need to set both `CC=cc` and `CXX=c++` since we can't assume that the C/C++ compiler will always be GCC. That is, unless the package only builds with GCC, them this is probably a better solution, but AFAIK `7zz` builds happily with Clang (at least the generic build).
