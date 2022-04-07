From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: 0.8.2 -> 1.0.1
Date: Thu, 07 Apr 2022 11:09:58 +0000
Message-ID: <167596.rc845008780@nixpkgs.nixlore.dev>
In-Reply-To: <167596.patch.9982187ea4e5@nixpkgs.nixlore.dev>
References: <167596@nixpkgs.nixlore.dev> <167596.patch.9982187ea4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167596#discussion_r845008780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -82,20 +87,13 @@ mkDerivation {
>    installPhase = ''
>      runHook preInstall
>  
> +    make install

This is not how it should be done. If you don't overwrite installPhase nix will automatically call make with the right arguments. The other stuff here should then be moved to postInstall.
