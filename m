From: "oceileachair" <oceileachair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Mon, 30 Aug 2021 12:34:24 +0000
Message-ID: <133303.rc698448464@nixpkgs.nixlore.dev>
In-Reply-To: <133303.rc697963900@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev> <133303.rc697963900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#discussion_r698448464
X-GitHub-Login: oceileachair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
> @@ -2,6 +2,52 @@
> [...]
> +      # Note: the XLFD font size is in decipoints.
> +      size = 2.39583 * config.services.xserver.dpi;
> +      sizeString = builtins.head (builtins.split "\\." (toString size));
> +    in
> +    {
> +      postInstall = ''
> +        alias='cursor -xfree86-cursor-medium-r-normal--0-${sizeString}-0-0-p-0-adobe-fontspecific'
> +        echo "$alias" > $out/lib/X11/fonts/Type1/fonts.alias

@rnhmjoj unsure if https://github.com/NixOS/nixpkgs/commit/9e8fcb0184170a97b4d0a933783bd7c83aff2ab2 was to fix this issue, but it doesn't appear that commit is in `nixpkgs-unstable` or `nixos-unstable` and this bug is preventing my system from building at the mo using those branches.

```console
error: builder for '/nix/store/8k26b5r6g0kxkd455qifiwm9b3k8yzcc-font-cursor-misc-1.0.3.drv' failed with exit code 1;
       last 10 log lines:
       >  /nix/store/1570w56jrkvr90w9x158vyb5vahnk18v-coreutils-8.32/bin/install -c -m 644 cursor.pcf.gz '/nix/store/282afm3312z6c4sj3bsfyil4jl0a80s1-font-cursor-misc-1.0.3/lib/X11/fonts/misc'
       > make  install-data-hook
       > make[2]: Entering directory '/build/font-cursor-misc-1.0.3'
       > /nix/store/yfwvq9fc7i2mbgymyzpf7az0gzv3lhx2-mkfontscale-1.2.1/bin/mkfontdir /nix/store/282afm3312z6c4sj3bsfyil4jl0a80s1-font-cursor-misc-1.0.3/lib/X11/fonts/misc
       > echo "** Warning: fonts.cache not built" ; echo "** Generate this file manually on host system using fc-cache"
       > ** Warning: fonts.cache not built
       > ** Generate this file manually on host system using fc-cache
       > make[2]: Leaving directory '/build/font-cursor-misc-1.0.3'
       > make[1]: Leaving directory '/build/font-cursor-misc-1.0.3'
       > /nix/store/vh1cpdrgrbipscys6lzr0sfcamr0r2vk-builder.sh: line 10: /nix/store/282afm3312z6c4sj3bsfyil4jl0a80s1-font-cursor-misc-1.0.3/lib/X11/fonts/Type1/fonts.alias: No such file or directory
```
