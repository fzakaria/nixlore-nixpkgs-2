From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Sat, 27 May 2023 15:25:49 +0000
Message-ID: <233301.rc1208036366@nixpkgs.nixlore.dev>
In-Reply-To: <233301.rc1208027126@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev> <233301.rc1208027126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#discussion_r1208036366
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30157,8 +30155,7 @@ with pkgs;
>  
>    emacsMacport = callPackage ../applications/editors/emacs/macport.nix {
>      withMacport = true;
> -
> -    gconf = null;
> +    gconf = gnome2.GConf;

This is the way.
gconf is not on the toplevel. Then it needs to receive an explicit value, whether if the underlying code will use it or not.
Since I am not using `null`...
