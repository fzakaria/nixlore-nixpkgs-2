From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: Substitute path to mysqldump
Date: Tue, 09 Aug 2022 14:59:00 +0000
Message-ID: <180768.rc941451999@nixpkgs.nixlore.dev>
In-Reply-To: <180768.rc940436346@nixpkgs.nixlore.dev>
References: <180768@nixpkgs.nixlore.dev> <180768.rc940436346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180768#discussion_r941451999
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
> @@ -13,6 +13,7 @@ let
>        ln -s ${dataDir}/public/uploads $out/public/uploads
>        ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
>        chmod +x $out/artisan
> +      substituteInPlace config/database.php --replace "/usr/local/bin" "${mariadb}/bin"

> This should be done in postPatch.

Doesn't work as $NIX_BUILD_TOP is empty during that phase:

```nix
    postPatch = ''
      echo 'ls -la $NIX_BUILD_TOP'
      ls -la $NIX_BUILD_TOP
      substituteInPlace config/database.php --replace "env('DB_DUMP_PATH', '/usr/local/bin')" "env('DB_DUMP_PATH', '${mariadb}/bin')"
    '';
```

building:
```
$ nix --log-format bar-with-logs build -f . snipe-it
snipe-it> unpacking sources
snipe-it> patching sources
snipe-it> ls -la $NIX_BUILD_TOP
snipe-it> total 48
snipe-it> drwx------ 1 nixbld nixbld    16 Aug  9 14:43 .
snipe-it> drwxr-x--- 1 nobody nixbld    54 Aug  9 14:43 ..
snipe-it> -rw-r--r-- 1 nixbld nixbld 48838 Aug  9 14:43 env-vars
snipe-it> substitute(): ERROR: file 'config/database.php' does not exist
error: builder for '/nix/store/8m7w0b82d3z9scfc18131nz54wsqp479-snipe-it.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > patching sources
       > ls -la $NIX_BUILD_TOP
       > total 48
       > drwx------ 1 nixbld nixbld    16 Aug  9 14:43 .
       > drwxr-x--- 1 nobody nixbld    54 Aug  9 14:43 ..
       > -rw-r--r-- 1 nixbld nixbld 48838 Aug  9 14:43 env-vars
       > substitute(): ERROR: file 'config/database.php' does not exist
       For full logs, run 'nix log /nix/store/8m7w0b82d3z9scfc18131nz54wsqp479-snipe-it.drv'.
```
