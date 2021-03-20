From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtstyleplugins: fix gtk2 background
Date: Sat, 20 Mar 2021 22:46:53 +0000
Message-ID: <112177.rc598169100@nixpkgs.nixlore.dev>
In-Reply-To: <112177.rc571551234@nixpkgs.nixlore.dev>
References: <112177@nixpkgs.nixlore.dev> <112177.rc571551234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112177#discussion_r598169100
X-GitHub-Login: kanashimia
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

I found out why fetchpatch didn't work - it doesen't prompt for new hash if it is an empty string, but fetchurl does - i will try to see if i can fix it, otherwise i'll file a bug report.
