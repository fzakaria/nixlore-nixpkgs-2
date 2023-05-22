From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Mon, 22 May 2023 19:37:38 +0000
Message-ID: <232012.rc1200964617@nixpkgs.nixlore.dev>
In-Reply-To: <232012.rc1199216049@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.rc1199216049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1200964617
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

> Also it is located in `/tmp` which gets wiped on reboot anyway.

That's not true https://search.nixos.org/options?channel=22.11&show=boot.cleanTmpDir&from=0&size=50&sort=relevance&type=packages&query=cleanTmp

I had my /tmp multiple times fill up because of faulty update scripts which usually breaks a lot of things
