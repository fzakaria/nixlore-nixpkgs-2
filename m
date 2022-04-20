From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Wed, 20 Apr 2022 17:42:40 +0000
Message-ID: <169343.rc854397025@nixpkgs.nixlore.dev>
In-Reply-To: <169343.rc853264508@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev> <169343.rc853264508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#discussion_r854397025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -13,6 +12,8 @@
>  , enableDmeventd ? false
>  , udevSupport ? !stdenv.hostPlatform.isStatic, udev ? null
>  , onlyLib ? stdenv.hostPlatform.isStatic
> +  # Otherwise we have a infinity recursion during static compilation
> +, enableUtilLinux ? !stdenv.hostPlatform.isStatic, util-linux ? null

They are not required and we shouldn't add new ones. I am pretty confident that we can remove all others, too and convert potential users to the boolean flags.
