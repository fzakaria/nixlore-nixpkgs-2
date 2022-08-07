From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/separate-debug-info.sh: don't inhibit strip hook
Date: Sun, 07 Aug 2022 11:36:04 +0000
Message-ID: <185537.rc939652647@nixpkgs.nixlore.dev>
In-Reply-To: <185537.patch.b3b672d5a16a@nixpkgs.nixlore.dev>
References: <185537@nixpkgs.nixlore.dev> <185537.patch.b3b672d5a16a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185537#discussion_r939652647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -38,26 +38,27 @@ _doStrip() {
> [...]
> -    dirs=${dirsNew}
> +    paths=${pathsNew}
>  
> -    if [ -n "${dirs}" ]; then
> -        echo "stripping (with command $cmd and flags $stripFlags) in$dirs"
> -        find $dirs -type f -exec $cmd $stripFlags '{}' \; 2>/dev/null
> +    if [ -n "${paths}" ]; then
> +        echo "stripping (with command $cmd and flags $stripFlags) in$paths"

```suggestion
        echo "stripping (with command $cmd and flags $stripFlags) in $paths"
```
