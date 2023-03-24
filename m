From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidia_x11: 525.89.02 -> 530.41.03
Date: Fri, 24 Mar 2023 03:27:18 +0000
Message-ID: <222762.rc1147081321@nixpkgs.nixlore.dev>
In-Reply-To: <222762.patch.91f99f14ff83@nixpkgs.nixlore.dev>
References: <222762@nixpkgs.nixlore.dev> <222762.patch.91f99f14ff83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222762#discussion_r1147081321
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -2,8 +2,25 @@ if [ -e .attrs.sh ]; then source .attrs.sh; fi
> [...]
> +        echo "runfile uses unknown compression '$compression'"
> +        return 1
> +        ;;
> +    esac
> +
>      skip=$(sed 's/^skip=//; t; d' $src)
> -    tail -n +$skip $src | xz -d | tar xvf -
> +    tail -n +$skip $src | $extractCmd | tar xvf -

I'd prefer to use libarchive here, see https://github.com/NixOS/nixpkgs/pull/222834/commits/8ef6f5f411b0bf6d7329ef20e30820819c5ea0c8
