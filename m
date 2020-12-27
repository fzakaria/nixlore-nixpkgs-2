From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets-kicad-macos init at 3.0.4
Date: Sun, 27 Dec 2020 01:36:56 +0000
Message-ID: <98538.rc549051511@nixpkgs.nixlore.dev>
In-Reply-To: <98538.patch.1832b2aedc57@nixpkgs.nixlore.dev>
References: <98538@nixpkgs.nixlore.dev> <98538.patch.1832b2aedc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98538#discussion_r549051511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.0/kicad.nix b/pkgs/development/libraries/wxwidgets/3.0/kicad.nix
> @@ -0,0 +1,76 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
> +    substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
> +    substituteInPlace configure --replace /usr /no-such-path
> +    substituteInPlace configure --replace \
> +      'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
> +      'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
> +    substituteInPlace configure --replace "-framework System" -lSystem

```suggestion
    substituteInPlace configure \
      --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE=' \
      --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB=' \
      --replace /usr /no-such-path \
      --replace 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' 'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"' \
      --replace "-framework System" -lSystem
```
