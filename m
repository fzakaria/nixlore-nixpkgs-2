From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove bash array compatibility hack
Date: Sun, 28 Nov 2021 11:17:44 +0000
Message-ID: <147629.rc757881058@nixpkgs.nixlore.dev>
In-Reply-To: <147629.patch.d961770c2f3e@nixpkgs.nixlore.dev>
References: <147629@nixpkgs.nixlore.dev> <147629.patch.d961770c2f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147629#discussion_r757881058
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -31,7 +31,7 @@ runHook() {
>      local hook
>      # Hack around old bash being bad and thinking empty arrays are
>      # undefined.
> -    for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}; do
> +    for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice}; do

If you were removing a hack for old bash, you’d also want to remove the comment saying there’s a hack for old bash.

However, that’s not what’s actually happening. The comment is wrong.

There is no array here. `${!hooksSlice}` is a (scalar) [indirect expansion](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html)—it expands to the value of the variable whose name is the value of `$hooksSlice`.

`${!hooksSlice+"${!hooksSlice}"}` is the correct way to quote this construction so that the `for` loop sees it exactly once if it does exist (we don’t want to split on whitespace), and skips it if it doesn’t exist (we don’t want to iterate over the empty string).
