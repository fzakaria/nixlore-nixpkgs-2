From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xfce4-screensaver: init at 4.16.0
Date: Fri, 19 Nov 2021 21:12:35 +0000
Message-ID: <146665.rc753535148@nixpkgs.nixlore.dev>
In-Reply-To: <146665@nixpkgs.nixlore.dev>
References: <146665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146665#discussion_r753535148
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
> @@ -81,6 +81,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    xfce4-terminal = callPackage ./applications/xfce4-terminal { };
>  
> +  xfce4-screensaver = callPackage ./applications/xfce4-screensaver { };

Wasn't sure if it might make sense to make this optional. It feels like a pretty integral part of the Xfce desktop environment to me (certainly more so, than, e.g., mousepad or parole), but the fact that no one had bothered to package it yet would seem to indicate that might not be a universal view.

`mate.nix` provides `environment.mate.excludePackages`, which allows any of the non-essential packages to be excluded without requiring a separate option for each one, seems like it could be a nice solution here, but also seems outside the scope of this pull request.
