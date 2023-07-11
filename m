From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fs2-knossos: init at 0.14.3
Date: Tue, 11 Jul 2023 12:04:16 +0000
Message-ID: <236650.rc1259636173@nixpkgs.nixlore.dev>
In-Reply-To: <236650.patch.808230e172a8@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev> <236650.patch.808230e172a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650#discussion_r1259636173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fs2-knossos/update.sh b/pkgs/games/fs2-knossos/update.sh
> @@ -0,0 +1,38 @@
> [...]
> +cd "$expDir/../../.."
> +
> +# Get current and latest versions.
> +owner=ngld
> +repo=old-knossos
> +currentVersion=$(nix-instantiate --eval --expr 'with import ./. {}; fs2-knossos.version' | tr -d '"')
> +latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
> +  "https://api.github.com/repos/$owner/$repo/releases/latest" | jq '.tag_name | split("v") | .[1]' --raw-output)

```suggestion
currentVersion=$(nix-instantiate --eval --expr 'with import ./. {}; fs2-knossos.version' | tr -d '"')
latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
  "https://api.github.com/repos/ngld/old-knossos/releases/latest" | jq '.tag_name | split("v") | .[1]' --raw-output)
```
