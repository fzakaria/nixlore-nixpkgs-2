From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-control-center: init at 5.6.3
Date: Fri, 17 Mar 2023 16:43:26 +0000
Message-ID: <219121.rc1140468717@nixpkgs.nixlore.dev>
In-Reply-To: <219121.rc1130057646@nixpkgs.nixlore.dev>
References: <219121@nixpkgs.nixlore.dev> <219121.rc1130057646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219121#discussion_r1140468717
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-control-center/default.nix b/pkgs/desktops/deepin/core/dde-control-center/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      name = "fix info for other distributions";
> +      url = "https://github.com/linuxdeepin/dde-control-center/commit/32394aa84f4b575e0a84a0813ba07b72cb1ba137.patch";
> +      sha256 = "sha256-r21oczFyhKarMuEkL8Ruzd8jqB/T+MfuUGrLNeQdZB8=";
> +    })
> +    ./fix-svg-render-for-themeitem.patch
> +    ./dont-show-endUserLicenseAgreement-for-deepinos.patch

`User-Experience-Program-License-Agreement-Community.md ` comes from a non-open source component（deepin-deepinid-client），It's only blank page if we didn't install deepin-deepinid-client

dde-control-center 6.0.0 is completely rewritten，not based on 5.6.*, so this patch cannot merge by upstream
