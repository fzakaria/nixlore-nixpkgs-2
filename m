From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Wed, 25 May 2022 07:01:12 +0000
Message-ID: <172849.rc881288021@nixpkgs.nixlore.dev>
In-Reply-To: <172849.rc880870670@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev> <172849.rc880870670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#discussion_r881288021
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -204,6 +204,20 @@ def get_profiles() -> List[str]:
> [...]
> +def should_update(v_from: str, v_to: str) -> int:
> +    # see https://github.com/systemd/systemd/blob/main/src/boot/bootctl.c compare_product function
> +
> +    len_from = len(v_from)
> +    len_to = len(v_to)
> +
> +    if len_from < len_to:
> +        return False

Ok, the type hint is fixed to be boolean.
