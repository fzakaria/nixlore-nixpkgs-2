From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmymoney: switch from qtwebkit to qtwebengine
Date: Sat, 19 Nov 2022 21:25:37 +0000
Message-ID: <201953.rc1027145286@nixpkgs.nixlore.dev>
In-Reply-To: <201953.rc1027133024@nixpkgs.nixlore.dev>
References: <201953@nixpkgs.nixlore.dev> <201953.rc1027133024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201953#discussion_r1027145286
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

> This could be written as a comment IMO.

Do you mean as a code comment in the source file itself, rather than just a comment on the PR? Like so:?
```suggestion
  # qtwebengine is not needed for building,
  # but when both qtwebengine and qtwebkit would be absent at build-time,
  # some features of alkemia would be disabled would be unavailable.
  # As we are unsure whether those features are needed,
  # we provide qtwebengine here.
  buildInputs = [ qtbase qtwebengine kdelibs4support plasma-framework knewstuff kpackage ];
```
