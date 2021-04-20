From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 20 Apr 2021 20:33:48 +0000
Message-ID: <119719.rc617013197@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615798873@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615798873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r617013197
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

We can set the `MEDIA_ROOT` in seahub settings, but seahub will attempt to upload avatars in there. I'll investigate to see if we can split the avatar directory from the other ones.
