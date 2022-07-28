From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Thu, 28 Jul 2022 16:03:21 +0000
Message-ID: <173661.rc932426562@nixpkgs.nixlore.dev>
In-Reply-To: <173661.rc922580015@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev> <173661.rc922580015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#discussion_r932426562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -10,7 +10,17 @@ with lib;
> [...]
> +
> +  documentation.man.enable = mkDefault false;
> +
>    documentation.nixos.enable = mkDefault false;
>  
>    programs.command-not-found.enable = mkDefault false;
> +
> +  services.logrotate.enable = mkDefault false;

> This module is used only in tests and in minimal ISO image.

No, it is also included for nixos-containers because otherwise the stupid ``environment.noXlibs`` option wouldn't mess with some software builds.
