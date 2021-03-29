From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix source exceeding output limit
Date: Mon, 29 Mar 2021 08:24:24 +0000
Message-ID: <117923.rc603099903@nixpkgs.nixlore.dev>
In-Reply-To: <117923.rc603088164@nixpkgs.nixlore.dev>
References: <117923@nixpkgs.nixlore.dev> <117923.rc603088164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117923#discussion_r603099903
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -59,14 +59,22 @@ let
> [...]
>            leaveDotGit = true;
> +          name = "qtwebengine-${substring 0 7 rev}.tar.gz";
> +          postFetch = ''
> +            # remove submodule .git directory
> +            rm -rf $out/src/3rdparty/.git
> +            # compress to not exceed the 2GB output limit
> +            mv $out source
> +            tar -I 'gzip -n' -cf $out source

Yep, there are several source of indeterminism: files order, timestamps, uid/gids, file modes and compression. Thankfully the debian maintainers already figured out most of these: 

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=647522
https://wiki.debian.org/ReproducibleBuilds/TimestampsInTarball
https://lists.nongnu.org/archive/html/help-tar/2015-05/msg00006.html
