From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmymoney: switch from qtwebkit to qtwebengine
Date: Sun, 20 Nov 2022 10:40:20 +0000
Message-ID: <201953.rc1027265577@nixpkgs.nixlore.dev>
In-Reply-To: <201953.rc1027133024@nixpkgs.nixlore.dev>
References: <201953@nixpkgs.nixlore.dev> <201953.rc1027133024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201953#discussion_r1027265577
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alkimia/default.nix b/pkgs/development/libraries/alkimia/default.nix
> @@ -14,7 +14,7 @@ mkDerivation rec {
>  
>    nativeBuildInputs = [ extra-cmake-modules doxygen graphviz ];
>  
> -  buildInputs = [ qtbase qtwebkit kdelibs4support plasma-framework knewstuff kpackage ];
> +  buildInputs = [ qtbase qtwebengine kdelibs4support plasma-framework knewstuff kpackage ];

Well, as written, I'm not _sure_ those features are being used / needed. (Nor that they're _not_ used / needed.) So maybe
```suggestion
  # qtwebengine is not a mandatory dependency, but it adds some features
  # we might need for alkimia's dependents. See:
  # https://github.com/KDE/alkimia/blob/v8.1.1/CMakeLists.txt#L124
  buildInputs = [ qtbase qtwebengine kdelibs4support plasma-framework knewstuff kpackage ];
```
