From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: add update script
Date: Fri, 13 Oct 2023 06:07:27 +0000
Message-ID: <245211.rc1357804800@nixpkgs.nixlore.dev>
In-Reply-To: <245211.patch.e286ed3aed97@nixpkgs.nixlore.dev>
References: <245211@nixpkgs.nixlore.dev> <245211.patch.e286ed3aed97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245211#discussion_r1357804800
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/update.sh b/pkgs/applications/networking/instant-messengers/qq/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +amd64_url=$(jq -r .x64DownloadUrl.deb <<< "$payload")
> +arm64_url=$(jq -r .armDownloadUrl.deb <<< "$payload")
> +
> +urlhash=$(grep -oP "(?<=QQNT/)[a-e0-9]+(?=/linuxqq)" <<< "$amd64_url")
> +version=$(grep -oP "(?<=/linuxqq_).*(?=_amd64.deb)" <<< "$amd64_url")
> +
> +sed -i -E -e "s#version = \".*\"#version = \"$version\"#" default.nix
> +sed -i -E -e "s#_hash = \".*\"#_hash = \"$urlhash\"#" default.nix

These two `sed -i` are useless with `source.nix`, `default.nix` should remain unchanged after the update.
