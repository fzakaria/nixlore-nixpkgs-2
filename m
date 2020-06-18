From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: error out if $mountPoint has bad permissions
Date: Thu, 18 Jun 2020 03:10:44 +0000
Message-ID: <90431.rc441943583@nixpkgs.nixlore.dev>
In-Reply-To: <90431.patch.460c0d608f40@nixpkgs.nixlore.dev>
References: <90431@nixpkgs.nixlore.dev> <90431.patch.460c0d608f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90431#discussion_r441943583
X-GitHub-Login: matthewbauer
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

i think mountPoint can be relative, so we should run `realpath $mountPoint`.
