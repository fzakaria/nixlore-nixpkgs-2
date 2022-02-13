From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-rounded-corners: init at 2021-11-06
Date: Sun, 13 Feb 2022 23:26:13 +0000
Message-ID: <150947.rc805431832@nixpkgs.nixlore.dev>
In-Reply-To: <150947.patch.90b0e30b3a9a@nixpkgs.nixlore.dev>
References: <150947@nixpkgs.nixlore.dev> <150947.patch.90b0e30b3a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150947#discussion_r805431832
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/kde-rounded-corners.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/kde-rounded-corners.nix
> @@ -0,0 +1,49 @@
> [...]
> +    prePatch = ''
> +      substituteInPlace CMakeLists.txt \
> +        --replace $\{MODULEPATH} "$out/lib/qt-${qtbase.version}/plugins" \
> +        --replace $\{DATAPATH} "$out/share"
> +    '';
> +    #for some reason, settings these in value in CMakeFlags doesn't work
> +
> +    nativeBuildInputs = [ pkgs.cmake pkgs.extra-cmake-modules ];


```suggestion
    nativeBuildInputs = [ cmake extra-cmake-modules ];
```
