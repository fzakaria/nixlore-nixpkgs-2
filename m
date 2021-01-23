From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd: add verbose option
Date: Sat, 23 Jan 2021 16:41:59 +0000
Message-ID: <108294.rc563172768@nixpkgs.nixlore.dev>
In-Reply-To: <108294.rc563161583@nixpkgs.nixlore.dev>
References: <108294@nixpkgs.nixlore.dev> <108294.rc563161583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108294#discussion_r563172768
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -63,9 +64,11 @@ trap 'fail' 0
> 
>  # Print a greeting.
> -echo
> -echo "[1;32m<<< NixOS Stage 1 >>>[0m"
> -echo
> +if [ ! -z "$verbose" ]; then

Thanks to both of you for the review! This should take care of that
