From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Thu, 08 Sep 2022 17:04:30 +0000
Message-ID: <172347.rc966208888@nixpkgs.nixlore.dev>
In-Reply-To: <172347@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r966208888
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/check-pc-files.sh b/pkgs/development/tools/build-managers/cmake/check-pc-files.sh
> @@ -0,0 +1,16 @@
> [...]
> +        grepout=$(grep --line-number '}//nix/store' "$file" || true)
> +        if [ -n "$grepout" ]; then
> +            echo "Broken paths found in a .pc file! $file" 1>&2
> +            echo "The following lines have issues (specifically '//' in paths)." 1>&2
> +            echo "$grepout" 1>&2
> +            echo "It is very likely that paths are being joined improperly." 1>&2
> +            echo 'ex: "${prefix}/@CMAKE_INSTALL_LIBDIR@" should be "@CMAKE_INSTALL_FULL_LIBDIR@"' 1>&2
> +            echo "Please see https://github.com/NixOS/nixpkgs/issues/144170 for more details." 1>&2

Would it make sense to throw this all into

```
{
    echo ...  # no redirect required
} 1>&2
```
?
