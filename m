From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 12:22:00 +0000
Message-ID: <119719.rc615799220@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615799220
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +              # link media into local seahubDir, for avatars
> +              mkdir -p ${seahubDir}/media
> +              for m in ${pkgs.python3Packages.seahub}/media/*/ ; do
> +                ln -s $m ${seahubDir}/media/
> +              done
> +              rm ${seahubDir}/media/avatars
> +              cp -rf ${pkgs.python3Packages.seahub}/media/avatars ${seahubDir}/media/
> +              chmod -R 0755 ${seahubDir}/media/avatars

What is going on here?
