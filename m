From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Sun, 25 Oct 2026 19:00:05 +0000
Message-ID: <245511.rc4372007883@nixpkgs.nixlore.dev>
In-Reply-To: <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r4372007883
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -190,13 +189,7 @@ in
>  
>      postInstall = ''
>        installManPage doc/*.1
> -
> -      # from u-boot's tools/env/README:
> -      # "You should then create a symlink from fw_setenv to fw_printenv. They
> -      # use the same program and its function depends on its basename."
> -      ln -s $out/bin/fw_printenv $out/bin/fw_setenv

I think it's fine to split the package by removing these from `ubootTools`, but this should be mentioned in the nixpkgs release notes as a breaking change.
