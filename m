From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Fri, 07 Nov 2025 18:19:36 +0000
Message-ID: <245511.rc2504897361@nixpkgs.nixlore.dev>
In-Reply-To: <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r2504897361
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -214,6 +206,20 @@ in
> [...]
> +    installDir = "$out/bin";
> +    hardeningDisable = [ ];
> +    dontStrip = false;
> +    extraMeta.platforms = lib.platforms.linux;
> +    extraMakeFlags = [ "envtools" ];
> +    filesToInstall = [ "tools/env/fw_printenv" ];
> +    postInstall = ''
> +      ln -sf fw_printenv $out/bin/fw_setenv

```suggestion
      # from u-boot's tools/env/README:
      # "You should then create a symlink from fw_setenv to fw_printenv. They
      # use the same program and its function depends on its basename."
      ln -sf fw_printenv $out/bin/fw_setenv
```
