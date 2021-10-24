From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 24 Oct 2021 14:15:22 +0000
Message-ID: <133537.rc735125272@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.335a9083b02d@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.335a9083b02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r735125272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ppd-files/patch-ppd-hook.sh b/pkgs/build-support/setup-hooks/patch-ppd-files/patch-ppd-hook.sh
> @@ -0,0 +1,192 @@
> [...]
> +      "$SHELL" -c 'gzip -9nS ".${0##*.}" "${0%.*}"'  \
> +      < gzipped
> +
> +    # enlist dependencies for propagation;
> +    # this is needed in case ppd files are compressed later
> +    # (Nix won't find dependency paths in compressed files)
> +    if test -s dependencies
> +    then

```suggestion
    if [ -s dependencies ]; then
```
