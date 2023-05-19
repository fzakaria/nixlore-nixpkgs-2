From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Fri, 19 May 2023 18:17:02 +0000
Message-ID: <232012.rc1199247162@nixpkgs.nixlore.dev>
In-Reply-To: <232012.rc1199216049@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.rc1199216049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1199247162
X-GitHub-Login: gador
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

I specifically didn't want to use `mktemp` for this exact reason I stated in the comment.
The `yarn-lock-converter` failed  on two test runs midway and this makes the tool resume. Also it is located in `/tmp` which gets wiped on reboot anyway. 
In my opinion this should _specifically_  not use `mktemp`
