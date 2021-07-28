From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 11:22:59 +0000
Message-ID: <131674.rc678210363@nixpkgs.nixlore.dev>
In-Reply-To: <131674.rc678052740@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev> <131674.rc678052740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#discussion_r678210363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/qtscrcpy/default.nix b/pkgs/misc/qtscrcpy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cp ../output/linux/release/QtScrcpy $out/bin/
> +    cp ${src}/third_party/scrcpy-server $out/
> +
> +    mkdir -p $out/share/pixmaps/
> +    cp ${src}/backup/logo.png $out/share/pixmaps/${pname}.png
> +    runHook postInstall
> +  '';
> +

This will most likely double wrap the program. qtWrapperArgs should be used.
