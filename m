From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Fri, 27 Oct 2023 08:26:36 +0000
Message-ID: <259901.rc1374241935@nixpkgs.nixlore.dev>
In-Reply-To: <259901.rc1374236336@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev> <259901.rc1374236336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#discussion_r1374241935
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
> @@ -1,49 +1,80 @@
> [...]
> -      substituteInPlace $out/share/applications/${pname}.desktop \
> -        --replace 'Exec=localsend_app' "Exec=$out/bin/localsend"
> +    preBuild = ''
> +      doPubGet flutter pub get --offline -v
> +      # $PUB_CACHE/hosted is a symlink to a store path.
> +      mv $PUB_CACHE/hosted $PUB_CACHE/hosted_copy
> +      cp -HR $PUB_CACHE/hosted_copy $PUB_CACHE/hosted
> +      substituteInPlace $PUB_CACHE/hosted/pub.dev/system_tray-*/linux/tray.cc \

> This should be put in a [package override](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/dart/package-overrides).

Thanks! Is there any documents?

> https://github.com/NixOS/nixpkgs/pull/263345 will change how this works, though. I suggest waiting until that goes through, and then a nicer solution can be made.

I'd like to wait for it if it can be merged in a week. I don't want to wait several months.
