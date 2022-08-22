From: "invokes-su" <invokes-su@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] javacc: 7.0.10 -> 7.0.12
Date: Mon, 22 Aug 2022 14:43:26 +0000
Message-ID: <187867.rc951529114@nixpkgs.nixlore.dev>
In-Reply-To: <187867.rc951520462@nixpkgs.nixlore.dev>
References: <187867@nixpkgs.nixlore.dev> <187867.rc951520462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187867#discussion_r951529114
X-GitHub-Login: invokes-su
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/javacc/default.nix b/pkgs/development/tools/parsing/javacc/default.nix
> @@ -21,8 +21,16 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/target
>      mv scripts $out/bin
>      mv target/javacc.jar $out/target/
> +    find -L "$out/bin" -type f -executable -print0 \
> +      | while IFS= read -r -d ''' file; do

The bat files are not marked executable after the `buildPhase`, that's why I added the `-executable` predicate in find.

Confirmed that there's no double wrapping.

```
$ ls -la /nix/store/z3qfl19qqizzgfay7vk18yb42mr3wb3y-javacc-7.0.12/bin/
total 44
dr-xr-xr-x 2 root root  225 Dec 31  1969 .
dr-xr-xr-x 4 root root   43 Dec 31  1969 ..
-r-xr-xr-x 1 root root  435 Dec 31  1969 javacc
-r--r--r-- 1 root root   94 Dec 31  1969 javacc.bat
-r-xr-xr-x 1 root root  220 Dec 31  1969 .javacc-wrapped
-r-xr-xr-x 1 root root  434 Dec 31  1969 jjdoc
-r--r--r-- 1 root root   93 Dec 31  1969 jjdoc.bat
-r-xr-xr-x 1 root root  219 Dec 31  1969 .jjdoc-wrapped
-r--r--r-- 1 root root 4466 Dec 31  1969 jjrun
-r-xr-xr-x 1 root root  435 Dec 31  1969 jjtree
-r--r--r-- 1 root root   94 Dec 31  1969 jjtree.bat
-r-xr-xr-x 1 root root  220 Dec 31  1969 .jjtree-wrapped
```
