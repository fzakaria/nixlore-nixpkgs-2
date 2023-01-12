From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Thu, 12 Jan 2023 15:39:41 +0000
Message-ID: <208685.rc1068280500@nixpkgs.nixlore.dev>
In-Reply-To: <208685.patch.7af47c9877dc@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.patch.7af47c9877dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1068280500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    update = stdenv.mkDerivation {
> +      name = "${finalAttrs.pname}-${finalAttrs.version}-update";
> +      shellHook = ''
> +        echo 'rec {'
> +        echo '  BASEDIR="$NIX_BUILD_TOP";'
> +        make --dry-run --print-data-base -f ${finalAttrs.src}/Makefile download \
> +          | egrep    '^[A-Z]+_(VER|URL|SUM|DIR) = ' \
> +          | sed 's_\([^ ]*\) = \(.*\)_\1 = "\2\";_' \

```suggestion
          | sed 's_\([^ ]*\) = \(.*\)_  \1 = "\2\";_' \
```
