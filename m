From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Sun, 15 May 2022 17:46:05 +0000
Message-ID: <172391.rc873202012@nixpkgs.nixlore.dev>
In-Reply-To: <172391.patch.c1fffdfffb43@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev> <172391.patch.c1fffdfffb43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#discussion_r873202012
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/missing_elf_deps.sh b/pkgs/applications/editors/vscode/extensions/cpptools/missing_elf_deps.sh
> @@ -11,7 +11,7 @@ function get_pkg_out() {
>    echo "$(nix-build -E "$nixExp" --no-out-link)${suffix}"
>  }
>  
> -interpreter="$(get_pkg_out "stdenv.glibc" "/lib/ld-linux-x86-64.so.2")"
> +interpreter="$(get_pkg_out "glibc" "/lib/ld-linux-x86-64.so.2")"

```suggestion
interpreter="$(get_pkg_out "stdenv.cc.libc" "/lib/ld-linux-x86-64.so.2")"
```
