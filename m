From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Mon, 02 Oct 2023 12:37:42 +0000
Message-ID: <256638.rc1342632796@nixpkgs.nixlore.dev>
In-Reply-To: <256638.rc1335091740@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.rc1335091740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1342632796
X-GitHub-Login: RaitoBezarius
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

@Mic92 offtopic but do we have documentation on how to use `nix-update-script` in nixpkgs?
