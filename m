From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Tue, 19 Apr 2022 16:24:59 +0000
Message-ID: <169343.rc853265656@nixpkgs.nixlore.dev>
In-Reply-To: <169343.rc853264508@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev> <169343.rc853264508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#discussion_r853265656
X-GitHub-Login: thiagokokada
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

Yeah, I think it is. I mostly add them since the other entries already had them.

I can remove it, though.
