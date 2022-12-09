From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring: 105.0.1-1486-g8581792 -> 106.0
Date: Fri, 09 Dec 2022 17:23:11 +0000
Message-ID: <205214.rc1044665633@nixpkgs.nixlore.dev>
In-Reply-To: <205214.rc1044242000@nixpkgs.nixlore.dev>
References: <205214@nixpkgs.nixlore.dev> <205214.rc1044242000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205214#discussion_r1044665633
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
> @@ -1,63 +1,51 @@
> [...]
> +    url = "https://springrts.com/dl/buildbot/default/master/${version}/source/spring_${version}_src.tar.gz";
> +    sha256 = "sha256-mSA4ioIv68NMEB72lYnwDb1QOuWr1VHwu4+grAoHlV0=";
>    };
>  
> -  # The cmake included module correcly finds nix's glew, however
> -  # it has to be the bundled FindGLEW for headless or dedicated builds
>    prePatch = ''
> +    patchShebangs .

A lot actually. Almost all shell scripts included have the wrong shebang.
