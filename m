From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: add autoPatchelfIgnoreMissing
Date: Sat, 20 Jun 2020 12:38:58 +0000
Message-ID: <89718.rc443127960@nixpkgs.nixlore.dev>
In-Reply-To: <89718.patch.9be312bce923@nixpkgs.nixlore.dev>
References: <89718@nixpkgs.nixlore.dev> <89718.patch.9be312bce923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89718#discussion_r443127960
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -141,7 +141,7 @@ autoPatchelfFile() {
>      # This makes sure the builder fails if we didn't find a dependency, because
>      # the stdenv setup script is run with set -e. The actual error is emitted
>      # earlier in the previous loop.
> -    [ $depNotFound -eq 0 ]
> +    [ $depNotFound -eq 0 ] || [ ! -z $autoPatchelfIgnoreMissing ]

Just a small nitpick:

```suggestion
    [ $depNotFound -eq 0 -o -n "$autoPatchelfIgnoreMissing" ]
```
