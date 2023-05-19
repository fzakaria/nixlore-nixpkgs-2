From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Fri, 19 May 2023 17:40:20 +0000
Message-ID: <232012.rc1199216049@nixpkgs.nixlore.dev>
In-Reply-To: <232012.patch.c3c2b4769e54@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.patch.c3c2b4769e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1199216049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
> @@ -0,0 +1,130 @@
> [...]
> +
> +# don't use mktemp, so if a network error happens, we can resume from there
> +mkdir -p /tmp/pgadmin-update-script
> +pushd /tmp/pgadmin-update-script
> +wget -nc $url
> +tar -xzf "pgadmin4-$newest_version.tar.gz"
> +cd "pgadmin4-$newest_version/web"
> +

We want to use mktemp to make the directory not predictable and don't interfere with previous runs of the script. This is also missing a trap to clean the directory up in case of an error
