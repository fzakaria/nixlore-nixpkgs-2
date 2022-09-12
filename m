From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable AMD touchpads with kernel 5.18.18+
Date: Mon, 12 Sep 2022 02:26:41 +0000
Message-ID: <185890.rc967940915@nixpkgs.nixlore.dev>
In-Reply-To: <185890.rc967639704@nixpkgs.nixlore.dev>
References: <185890@nixpkgs.nixlore.dev> <185890.rc967639704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185890#discussion_r967940915
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -846,6 +846,8 @@ let
>        MOUSE_PS2_VMMOUSE  = yes;
>        MTRR_SANITIZER     = yes;
>        NET_FC             = yes; # Fibre Channel driver support
> +      # Needed for touchpads to work on some AMD laptops
> +      PINCTRL_AMD        = whenAtLeast "5.19" yes;

`whenAtLeast` uses `lib.versionAtLeast` under the hood which will happily take a 3 component version. Feel like whipping up a PR?
