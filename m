From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cling: tidy/simplify + add experimental libc++ support
Date: Fri, 18 Aug 2023 13:22:17 +0000
Message-ID: <247253.rc1298447151@nixpkgs.nixlore.dev>
In-Reply-To: <247253.rc1297446865@nixpkgs.nixlore.dev>
References: <247253@nixpkgs.nixlore.dev> <247253.rc1297446865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247253#discussion_r1298447151
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -1,22 +1,38 @@
> [...]
> +, runCommandNoCC
> +, zlib
> +
> +# *NOT* from LLVM 9!
> +# It would be cleanest to use LLVM 9's clang to build this, but it errors.
> +# So we use a later version of Clang to compile, but we check out the Cling
> +# fork of Clang 9 to build Cling against, as it expects.
> +, clangStdenv

Done
