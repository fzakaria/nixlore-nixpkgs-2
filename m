From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: error out if $mountPoint has bad permissions
Date: Thu, 18 Jun 2020 04:20:48 +0000
Message-ID: <90431.rc441959847@nixpkgs.nixlore.dev>
In-Reply-To: <90431.rc441943583@nixpkgs.nixlore.dev>
References: <90431@nixpkgs.nixlore.dev> <90431.rc441943583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90431#discussion_r441959847
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -71,6 +71,17 @@ if ! test -e "$mountPoint"; then
>      exit 1
>  fi
>  
> +# Verify permissions are okay-enough
> +checkPath="$mountPoint"

Good call, otherwise that'd indeed just loop forever. Good catch!
