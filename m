From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Sat, 22 Jul 2023 18:10:21 +0000
Message-ID: <232557.rc1271327627@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1252356139@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1252356139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1271327627
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/update.sh b/pkgs/development/python-modules/hikari/update.sh
> @@ -0,0 +1,9 @@
> [...]
> +#! nix-shell -i bash -p gnused curl jq common-updater-scripts
> +# Update version
> +VERSION="$(curl -sL "https://api.github.com/repos/buchen/portfolio/tags" | jq '.[0].name' --raw-output)"
> +update-source-version portfolio "$VERSION"
> +
> +# Update Git hash (see ./README.md)
> +GIT_HASH=$(curl "https://api.github.com/repos/hikari-py/hikari/tags" | jq 'map(select(.name == "'$VERSION'")) | .[0].commit.sha' | sed 's/"//g')
> +sed -i "s/git_hash = \"[a-f0-9]\{40\}\"/git_hash = \"$GIT_HASH\"/g" ./default.nix

I found another neat solution to get the commit hash without breaking reproducibility on the nix layer. The pattern used on fastly is to fetch the full git, store the hash and then remove the git folder.

https://github.com/NixOS/nixpkgs/blob/dec7d29544716eadebcc0959c846651fd3b09781/pkgs/misc/fastly/default.nix#L25
