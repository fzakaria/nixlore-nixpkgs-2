From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add plugin support
Date: Thu, 29 Jun 2023 13:08:04 +0000
Message-ID: <240521.rc1246596809@nixpkgs.nixlore.dev>
In-Reply-To: <240521.rc1246592115@nixpkgs.nixlore.dev>
References: <240521@nixpkgs.nixlore.dev> <240521.rc1246592115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240521#discussion_r1246596809
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -57,29 +64,26 @@ let
> [...]
> -          ln -s ${cmake} bin/cmake/linux
> -          # bundled gdb does not find libcrypto 10
> -          rm -rf bin/gdb/linux
> -          ln -s ${gdb} bin/gdb/linux
> +          ls -d $PWD/bin/gdb/linux/x64/lib/python3.8/lib-dynload/* |
> +          xargs patchelf \
> +            --replace-needed libssl.so.10 libssl.so \
> +            --replace-needed libcrypto.so.10 libcrypto.so

I think its because they add a couple of patches so some integration works better? I don't remember at all
