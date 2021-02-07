From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtstyleplugins: fix gtk2 background
Date: Sun, 07 Feb 2021 18:23:53 +0000
Message-ID: <112177.rc571661674@nixpkgs.nixlore.dev>
In-Reply-To: <112177.rc571551234@nixpkgs.nixlore.dev>
References: <112177@nixpkgs.nixlore.dev> <112177.rc571551234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112177#discussion_r571661674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtstyleplugins/default.nix b/pkgs/development/libraries/qtstyleplugins/default.nix
> @@ -10,7 +10,10 @@ mkDerivation {
>      sha256 = "085wyn85nrmzr8nv5zv7fi2kqf8rp1gnd30h72s30j55xvhmxvmy";
>    };
>  
> -  patches = [ ./fix-build-against-Qt-5.15.patch ];
> +  patches = [
> +    ./fix-build-against-Qt-5.15.patch
> +    ./fix-gtk2-background.patch

Wer can't use fetchurl because it does not normalise the patch.

After the download is cached AUR can delete it and we still have it available.

I don't care if both patches are fetched or not but vendoring patches just makes the repo big and they need to be maintained or adapted.
