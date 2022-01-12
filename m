From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.sponsorblock: unstable-2020-07-05 -> unstable-2021-12-23
Date: Wed, 12 Jan 2022 02:07:16 +0000
Message-ID: <154563.rc782658300@nixpkgs.nixlore.dev>
In-Reply-To: <154563.patch.e8f170c46959@nixpkgs.nixlore.dev>
References: <154563@nixpkgs.nixlore.dev> <154563.patch.e8f170c46959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154563#discussion_r782658300
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/update-sponsorblock.sh b/pkgs/applications/video/mpv/scripts/update-sponsorblock.sh
> @@ -0,0 +1,49 @@
> [...]
> +
> +mpv_sponsorblock_new_sha256=$(nix-prefetch-git --rev "$mpv_sponsorblock_new_rev" "$mpv_sponsorblock_git" \
> +    | jq -r .sha256)
> +
> +sed -e "s/^ *version =.*/  version = \"$mpv_sponsorblock_new_version\";/" \
> +    -e "s/^ *rev =.*/    rev = \"$mpv_sponsorblock_new_rev\";/" \
> +    -e "0,/^ *sha256 =.*/ s//    sha256 = \"$mpv_sponsorblock_new_sha256\";/" \
> +    -i sponsorblock.nix

All of this can be replaced with update-source-version
