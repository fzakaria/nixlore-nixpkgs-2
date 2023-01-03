From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-version: output configurationRevision
Date: Tue, 03 Jan 2023 19:14:28 +0000
Message-ID: <161237.rc1060881014@nixpkgs.nixlore.dev>
In-Reply-To: <161237.rc1055573668@nixpkgs.nixlore.dev>
References: <161237@nixpkgs.nixlore.dev> <161237.rc1055573668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161237#discussion_r1060881014
X-GitHub-Login: miallo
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
> +      echo "$0: configuration revision is unknown" >&2

Yes - I wasn't sure if this was in the scope of this PR, but I think it makes sense :)
