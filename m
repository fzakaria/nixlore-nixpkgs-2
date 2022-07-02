From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix bash exit handlers
Date: Sat, 02 Jul 2022 14:01:08 +0000
Message-ID: <179896.rc912365876@nixpkgs.nixlore.dev>
In-Reply-To: <179896.rc912362985@nixpkgs.nixlore.dev>
References: <179896@nixpkgs.nixlore.dev> <179896.rc912362985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179896#discussion_r912365876
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/_maintainers/update-bin-srcs-lib.sh b/pkgs/applications/editors/vscode/extensions/_maintainers/update-bin-srcs-lib.sh
> @@ -37,14 +37,12 @@ prefetchExtensionUnpacked() {
> [...]
>  
>    function rm_tmpdir() {
> -    1>&2 printf "rm -rf -- %q\n" "$tmpDir"
> -    rm -rf -- "$tmpDir"
> -    unset tmpDir
> -    trap - INT TERM HUP EXIT
> +    1>&2 printf "rm -rf %q\n" "$tmpDir"
> +    rm -rf "$tmpDir"

No, we also don't do this at other places in nixpkgs. `tmpDir` is guaranteed to never begin with a `-`.
