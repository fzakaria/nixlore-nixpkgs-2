From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Tue, 19 Apr 2022 16:23:51 +0000
Message-ID: <169343.rc853264508@nixpkgs.nixlore.dev>
In-Reply-To: <169343.patch.c9de099fa1b0@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev> <169343.patch.c9de099fa1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#discussion_r853264508
X-GitHub-Login: Mindavi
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

I think the ? null pattern is discouraged, maybe @SuperSandro2000 can shed some light on that
