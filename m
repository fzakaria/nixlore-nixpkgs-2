From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Mon, 06 Feb 2023 10:06:58 +0000
Message-ID: <214840.rc1097175673@nixpkgs.nixlore.dev>
In-Reply-To: <214840.patch.75b28a6d3778@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev> <214840.patch.75b28a6d3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#discussion_r1097175673
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10041,7 +10041,7 @@ with pkgs;
>    grocy = callPackage ../servers/grocy { };
>  
>    inherit (callPackage ../servers/nextcloud {})
> -    nextcloud23 nextcloud24 nextcloud25;
> +    nextcloud nextcloud23 nextcloud24 nextcloud25;

This won't evaluate properly because of this safety-check in the module: https://github.com/NixOS/nixpkgs/blob/0a6e6cf7e698a6a08a62d8863e2c66b36d5db0d9/nixos/modules/services/web-apps/nextcloud.nix#L721-L729

Also, `pkgs.nextcloud` seems pretty misleading to me, this really sounds like a package-name to me. Can't we call it `mkNextcloudPackage` or something like that?
