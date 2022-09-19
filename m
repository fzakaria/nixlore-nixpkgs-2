From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svg2pdf: init at 0.4.0
Date: Mon, 19 Sep 2022 13:16:12 +0000
Message-ID: <191914.rc974235566@nixpkgs.nixlore.dev>
In-Reply-To: <191914.r1112232568@nixpkgs.nixlore.dev>
References: <191914@nixpkgs.nixlore.dev> <191914.r1112232568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191914#discussion_r974235566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/svg2pdf/update.sh b/pkgs/tools/graphics/svg2pdf/update.sh
> @@ -0,0 +1,22 @@
> [...]
> +git clone -b "v${version}" --depth=1 https://github.com/typst/svg2pdf "$checkout"
> +cd "$checkout"
> +
> +cargo generate-lockfile
> +mv Cargo.lock "$here"
> +cd $here
> +
> +rm -rf "$checkout"

This should be in a trap.
