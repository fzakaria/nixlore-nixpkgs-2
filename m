From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: add fw_printenv/fw_setenv tool
Date: Sun, 01 Dec 2024 16:43:56 +0000
Message-ID: <256625.rc1864950614@nixpkgs.nixlore.dev>
In-Reply-To: <256625.rc1864817078@nixpkgs.nixlore.dev>
References: <256625@nixpkgs.nixlore.dev> <256625.rc1864817078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256625#discussion_r1864950614
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -147,19 +147,26 @@ in {
> [...]
> +
>      filesToInstall = [
>        "tools/dumpimage"
>        "tools/fdtgrep"
>        "tools/kwboot"
>        "tools/mkenvimage"
>        "tools/mkimage"
> +      "tools/env/fw_printenv"

`filesToInstall` is used during the `installPhase`, and `postInstall` is ran after the `filesToInstall` takes effect. See https://github.com/nixos/nixpkgs/blob/79ebfff204184c11defca048724691e162a14be7/pkgs/misc/uboot/default.nix#L118
