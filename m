From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.3.4 -> 1.4.5
Date: Mon, 21 Aug 2023 06:33:56 +0000
Message-ID: <250418.rc1299666305@nixpkgs.nixlore.dev>
In-Reply-To: <250418.rc1299442954@nixpkgs.nixlore.dev>
References: <250418@nixpkgs.nixlore.dev> <250418.rc1299442954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250418#discussion_r1299666305
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
> @@ -50,6 +50,11 @@ buildNpmPackage rec {
>      ./disable-updater-ui.patch
>    ];
>  
> +  postPatch = ''
> +    # Prevent build scripts from including this file in builds
> +    rm src/plugins/_core/settings.tsx.orig

It's possible that the patch doesn't apply cleanly (line numbers might have changed) which is why patch might leave the original file there as a backup.

I could try updating the patches to see if that fixes it
