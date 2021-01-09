From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: pass data via json to the build to avoid whitespace issues
Date: Sat, 09 Jan 2021 19:08:56 +0000
Message-ID: <108779.rc554461364@nixpkgs.nixlore.dev>
In-Reply-To: <108779.patch.db0248c47bc9@nixpkgs.nixlore.dev>
References: <108779@nixpkgs.nixlore.dev> <108779.patch.db0248c47bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108779#discussion_r554461364
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
> @@ -2,43 +2,40 @@ source $stdenv/setup
> [...]
> +    target="$(jq -nr '$item.target' --argjson item "$item")"
> +    mode="$(jq -nr '$item.mode' --argjson item "$item")"
> +    user="$(jq -nr '$item.user' --argjson item "$item")"
> +    group="$(jq -nr '$item.group' --argjson item "$item")"
> 
>      if [[ "$source" =~ '*' ]]; then
> 
>          # If the source name contains '*', perform globbing.

The special handling for glob patterns here should probably be either documented or dropped.
People might be surprised if they have files in /etc with a * in them..
