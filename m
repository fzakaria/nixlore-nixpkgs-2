From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.3 -> 0.4.1
Date: Fri, 22 Apr 2022 19:04:59 +0000
Message-ID: <165600.rc856499081@nixpkgs.nixlore.dev>
In-Reply-To: <165600.rc835910437@nixpkgs.nixlore.dev>
References: <165600@nixpkgs.nixlore.dev> <165600.rc835910437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165600#discussion_r856499081
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27525,9 +27525,8 @@ with pkgs;
>  
>    merkaartor = libsForQt5.callPackage ../applications/misc/merkaartor { };
>  
> -  mepo = callPackage ../applications/misc/mepo {
> -    zig = zig_0_8_1;
> -  };
> +  mepo = callPackage ../applications/misc/mepo { };
> +  mepo-wayland = callPackage ../applications/misc/mepo { withWayland = true; };

This is needed for either Wayland or X11 but I think it's OK to default to Wayland.
