From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 21 Apr 2021 20:48:39 +0000
Message-ID: <119719.rc617866371@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615798873@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615798873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r617866371
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +          if [ ! -d "${seahubDir}" ]; then
> +              mkdir ${seahubDir}
> +              ln -sf ${seahubSettings} ${centralConfigDir}/seahub_settings.py
> +              # link media into local seahubDir, for avatars
> +              mkdir -p ${seahubDir}/media
> +              for m in ${pkgs.python3Packages.seahub}/media/*/ ; do
> +                ln -s $m ${seahubDir}/media/
> +              done

I've tested to split the two but this is not possible, the app expects "avatars" to be a sub directory of media:
```
[ERROR] seahub.api2.endpoints.user_avatar:72 post The joined path (/var/lib/seafile/seahub/media/avatars/9/d/d64c8112b59fbad4889be2c780f3dc/2fac4ed4f235928d0e79e46ae85dbc40.jpg) is located outside of the base path component (/nix/store/q84i4j6f2g87iia39l1vpj71hz1njbq0-python3.8-seahub-8.0.4/media)
```
