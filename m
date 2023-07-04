From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Tue, 04 Jul 2023 21:00:00 +0000
Message-ID: <232557.rc1252356139@nixpkgs.nixlore.dev>
In-Reply-To: <232557.r1513405423@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.r1513405423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1252356139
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

```suggestion
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p gnused curl jq common-updater-scripts
# Update version
TAGS=$(curl -sL "https://api.github.com/repos/hikari-py/hikari/tags")
VERSION="$(echo $TAGS | jq '.[0].name' --raw-output)"
GIT_HASH=$(echo $TAGS | jq 'map(select(.name == "'$VERSION'")) | .[0].commit.sha' --raw-output)

update-source-version "python3Packages.hikari" "$VERSION" --rev=$GIT_HASH
```

I assume you forgot to update the package name :slightly_smiling_face: 
Also i suggest some changes there. the sed does not work when updating, i assume that the local path is not correct and a pull package path has to be given.

but i also looked around some other update scripts and found that you can also update rev, what is actually our git_hash variable, and with my overall suggestion (at least i think) its more consistent.
