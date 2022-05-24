From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Tue, 24 May 2022 19:21:01 +0000
Message-ID: <172849.rc880870670@nixpkgs.nixlore.dev>
In-Reply-To: <172849.patch.a30de3b849bb@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev> <172849.patch.a30de3b849bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#discussion_r880870670
X-GitHub-Login: SuperSandro2000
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

The type hint is wrong if we return a boolean here.
