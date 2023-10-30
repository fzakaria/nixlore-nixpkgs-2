From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-2: don't write to /dev/kmsg if booting in container
Date: Mon, 30 Oct 2023 08:36:48 +0000
Message-ID: <254416.rc1375849910@nixpkgs.nixlore.dev>
In-Reply-To: <254416.patch.d6fcc9719eb7@nixpkgs.nixlore.dev>
References: <254416@nixpkgs.nixlore.dev> <254416.patch.d6fcc9719eb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254416#discussion_r1375849910
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -54,7 +54,7 @@ if [ ! -e /proc/1 ]; then
>  fi
>  
>  
> -if [ "${IN_NIXOS_SYSTEMD_STAGE1:-}" = true ]; then
> +if [ "${IN_NIXOS_SYSTEMD_STAGE1:-}" = true ] || [ -n "$container" ] ; then

I think it would make more sense to check for the non-existence of /dev/kmsg here.  A container is one case where there's no /dev/kmsg, but if there are others, we'd want to do the same thing here, right?
