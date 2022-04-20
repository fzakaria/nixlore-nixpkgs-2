From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 20 Apr 2022 01:19:30 +0000
Message-ID: <169296.rc853649323@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc853430672@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc853430672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853649323
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -0,0 +1,15 @@
> [...]
> +}:
> +
> +qtModule {
> +  pname = "qtdeclarative";
> +  qtInputs = [ qtbase qtshadertools ];
> +  propagatedBuildInputs = [ openssl python3 ];
> +  preConfigure = ''
> +    export LD_LIBRARY_PATH="$PWD/build/lib''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"

```
qtbase> /build/qtbase-everywhere-src-6.3.0/build/libexec/qvkgen: error while loading shared libraries: libQt6Core.so.6: cannot open shared object file: No such file or directory
```
It tries to run binaries just built when building, without the proper rpath or LD_LIBRARY_PATH, that would just not work.
