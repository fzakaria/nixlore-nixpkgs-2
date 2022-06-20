From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Mon, 20 Jun 2022 18:47:40 +0000
Message-ID: <178191.rc901936098@nixpkgs.nixlore.dev>
In-Reply-To: <178191.rc901456296@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.rc901456296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901936098
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -37,7 +37,9 @@ done
>  
>  [ "$timeout" = "" -o "$default" = "" ] && usage
>  
> -mkdir -p $target/nixos
> +if [[ -n "@copyKernels@" ]]; then

Actually I just realized there's a problem _here_: this mkdir is necessary even if copyKernels = false, if it's on a different fs. Any objections to just leaving this mkdir in place all the time? It'll leave an empty dir if not copying, but otherwise harmless.
