From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Fri, 12 May 2023 17:32:08 +0000
Message-ID: <229210.rc1192636305@nixpkgs.nixlore.dev>
In-Reply-To: <229210.patch.177b17abb0af@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev> <229210.patch.177b17abb0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#discussion_r1192636305
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/apple.nix b/pkgs/os-specific/darwin/cctools/apple.nix
> @@ -1,118 +1,133 @@
> [...]
> +    patches = [
> +      ./cctools-add-missing-vtool-libstuff-dep.patch
> +    ];
> +
> +    postPatch = ''
> +      for file in libstuff/writeout.c misc/libtool.c misc/lipo.c; do
> +        substituteInPlace "$file" \
> +          --replace '__builtin_available(macOS 10.12, *)' '0'

I wonder if we can drop this once the LLVM bump lands. It appears `__builtin_available` was added in Clang 12. (Or make it conditional since the bootstrap still needs to be build with older Clangs.)
