From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Thu, 01 Sep 2022 22:48:37 +0000
Message-ID: <184978.rc961159695@nixpkgs.nixlore.dev>
In-Reply-To: <184978.patch.2c2366f68134@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev> <184978.patch.2c2366f68134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#discussion_r961159695
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/update.sh b/pkgs/applications/networking/cluster/cmctl/update.sh
> @@ -0,0 +1,41 @@
> [...]
> +OLD_VERSION="$(nix-instantiate --eval -E "with import $NIXPKGS_PATH {}; cmctl.version or (builtins.parseDrvName cmctl.name).version" | tr -d '"')"
> +LATEST_TAG="$(curl --silent "https://api.github.com/repos/cert-manager/cert-manager/releases" | jq '.[].tag_name' --raw-output | sed '/-/d' | sort --version-sort -r | head -n 1)"
> +LATEST_VERSION="${LATEST_TAG:1}"
> +
> +if [ ! "$OLD_VERSION" = "$LATEST_VERSION" ]; then
> +    SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/cert-manager/cert-manager/archive/refs/tags/${LATEST_TAG}.tar.gz)
> +    TAG_SHA=$(curl -s "https://api.github.com/repos/cert-manager/cert-manager/git/ref/tags/${LATEST_TAG}" | jq -r '.object.sha')
> +    TAG_COMMIT_SHA=$(curl -s "https://api.github.com/repos/cert-manager/cert-manager/git/tags/${TAG_SHA}" | jq '.object.sha' --raw-output)

```suggestion
    TAG_COMMIT_SHA=$(curl -s ${GITHUB_TOKEN:+"-u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/cert-manager/cert-manager/git/tags/${TAG_SHA}" | jq '.object.sha' --raw-output)
```
