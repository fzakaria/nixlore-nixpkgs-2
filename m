From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix source exceeding output limit
Date: Mon, 29 Mar 2021 10:57:32 +0000
Message-ID: <117923.rc603198956@nixpkgs.nixlore.dev>
In-Reply-To: <117923.rc603086561@nixpkgs.nixlore.dev>
References: <117923@nixpkgs.nixlore.dev> <117923.rc603086561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117923#discussion_r603198956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -59,14 +59,22 @@ let
> [...]
> +          sha256 = "0646fk8gg6lcsp1c50is9jcvr7yifn508709jgds90cnvzzb42mx";
>            inherit rev branchName;
>            fetchSubmodules = true;
>            leaveDotGit = true;
> +          name = "qtwebengine-${substring 0 7 rev}.tar.gz";
> +          postFetch = ''
> +            # remove submodule .git directory
> +            rm -rf $out/src/3rdparty/.git

Generally ``rm -f`` should be avoided because it silently fails but doing chmod +w before is als not nice.
