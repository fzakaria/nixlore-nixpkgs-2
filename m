From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kiwix-tools: init at 3.4.0
Date: Wed, 21 Dec 2022 13:52:59 +0000
Message-ID: <206254.rc1054413504@nixpkgs.nixlore.dev>
In-Reply-To: <206254.patch.f45dd59576c3@nixpkgs.nixlore.dev>
References: <206254@nixpkgs.nixlore.dev> <206254.patch.f45dd59576c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206254#discussion_r1054413504
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/lib.nix b/pkgs/applications/misc/kiwix/lib.nix
> @@ -51,4 +51,12 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      patchShebangs scripts
>    '';
> +
> +  meta = with lib; {
> +    description = "Common code base for all Kiwix ports";
> +    homepage = "https://kiwix.org";
> +    license = licenses.gpl3;

In their READMEs libkiwix and kiwix-tools state "GPLv3 or later" as the license.

Use `license = licenses.gpl3Plus;` to avoid ambiguity with `gpl3Only`.

https://github.com/kiwix/kiwix-tools#license
https://github.com/kiwix/libkiwix#license
