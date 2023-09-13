From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Wed, 13 Sep 2023 10:39:35 +0000
Message-ID: <244648.rc1324321587@nixpkgs.nixlore.dev>
In-Reply-To: <244648.patch.96636058993a@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.patch.96636058993a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1324321587
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
> @@ -0,0 +1,59 @@
> [...]
> +  # Make the shared paths absolute
> +  install_name_tool -id $targetLib $targetLib
> +  # Get all dependent shared libs
> +  libs="$(otool -L $targetLib \
> +          | sed --regexp-extended \
> +                --expression='s|^\s+(.+)\s\(.+\)|\1|g' \
> +          | grep --extended-regexp \
> +                 --invert-match '^(/nix/store|/System)'

```suggestion
                 --invert-match '^(/nix/store|/System|/usr/lib/libSystem)'
```
I think this should solve the issue with libSystem, but I haven't tested it, so I'm not completely sure
