From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidia_x11: 525.89.02 -> 530.41.03
Date: Fri, 24 Mar 2023 09:30:43 +0000
Message-ID: <222762.rc1147317768@nixpkgs.nixlore.dev>
In-Reply-To: <222762.rc1147081321@nixpkgs.nixlore.dev>
References: <222762@nixpkgs.nixlore.dev> <222762.rc1147081321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222762#discussion_r1147317768
X-GitHub-Login: Kiskae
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

That would've been great to know about before I created my bash/sed house of cards, will update in a minute.
