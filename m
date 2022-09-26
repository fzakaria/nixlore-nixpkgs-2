From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Mon, 26 Sep 2022 09:23:00 +0000
Message-ID: <191729.rc979774313@nixpkgs.nixlore.dev>
In-Reply-To: <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r979774313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,147 @@
> [...]
> +  SEARCH_LIB = "${libGLU.out}/lib ${libGL.out}/lib ";
> +
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace configure --replace \
> +      'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
> +      'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
> +    substituteInPlace configure --replace \
> +      "-framework System" "-lSystem"

```suggestion
    substituteInPlace configure \
      --replace 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' 'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
    substituteInPlace configure \
      --replace "-framework System" "-lSystem"
```
