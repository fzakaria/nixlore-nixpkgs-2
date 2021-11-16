From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Tue, 16 Nov 2021 05:17:58 +0000
Message-ID: <131891.rc749906313@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc748920212@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc748920212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r749906313
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -56,6 +58,10 @@ mkYarnPackage rec {
>      runHook postBuild
>    '';
>  
> +  darwinIconCmds = ''
> +    makeicns -in $out/share/element/electron/build/icons/512x512.png -out $out/share/element/electron/build/icons/element.icns

One big disadvantage of makeicns is that it doesn't work from inside of our darwin sandbox.
