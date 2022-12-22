From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-version: output configurationRevision
Date: Thu, 22 Dec 2022 15:19:57 +0000
Message-ID: <161237.rc1055570337@nixpkgs.nixlore.dev>
In-Reply-To: <161237.patch.3b5456608a68@nixpkgs.nixlore.dev>
References: <161237@nixpkgs.nixlore.dev> <161237.patch.3b5456608a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161237#discussion_r1055570337
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -13,6 +13,13 @@ case "$1" in
>      fi
>      echo "@revision@"
>      ;;
> +  --configuration-revision)
> +    if [[ "@configurationRevision@" =~ "@" ]]; then

This is kind of awful, but probably fine for now. I think nixos-version would make a good candidate for `__structuredAttrs` once https://github.com/NixOS/nixpkgs/pull/175649 lands in master.
