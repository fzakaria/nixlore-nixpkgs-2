From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Sun, 24 Sep 2023 02:41:09 +0000
Message-ID: <256638.rc1335091740@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1335091740
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/update.sh b/pkgs/tools/filesystems/bcachefs-tools/update.sh
> @@ -0,0 +1,13 @@
> [...]
> +cd $(dirname "${BASH_SOURCE[0]}")
> +
> +rm -rf bcachefs-tools.git
> +git clone --depth=1 --bare "http://github.com/koverstreet/bcachefs-tools.git"
> +DATE=$(git --git-dir=bcachefs-tools.git log --date=short --pretty=format:%ad HEAD)
> +rm -rf bcachefs-tools.git
> +
> +nix-prefetch-github koverstreet bcachefs-tools | jq --arg date $DATE '. + {date:$date}' > version.json

I might be biased, but you could achieve the same using `nix-update --version=branch` without extra files and `updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };`. Might be less code (also you might have to pull from github). But now the code written anyway...
