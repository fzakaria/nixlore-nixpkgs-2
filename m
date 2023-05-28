From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Sun, 28 May 2023 11:06:31 +0000
Message-ID: <233301.rc1208508003@nixpkgs.nixlore.dev>
In-Reply-To: <233301.rc1208027126@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev> <233301.rc1208027126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#discussion_r1208508003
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

I can't know for sure. The Nix code by itself filters gconf when building for Darwin, so my guess is that it isn't needed.
