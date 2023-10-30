From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-2: don't write to /dev/kmsg if booting in container
Date: Mon, 30 Oct 2023 08:43:29 +0000
Message-ID: <254416.rc1375857650@nixpkgs.nixlore.dev>
In-Reply-To: <254416.rc1375849910@nixpkgs.nixlore.dev>
References: <254416@nixpkgs.nixlore.dev> <254416.rc1375849910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254416#discussion_r1375857650
X-GitHub-Login: lblasc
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

I've initially started by checking for `/dev/kmsg`, a bit differently. I agree it will cover all cases where `/dev/kmsg` is missing.
