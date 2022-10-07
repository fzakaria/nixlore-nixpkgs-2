From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigdigger: init at 0.3.0
Date: Fri, 07 Oct 2022 22:43:02 +0000
Message-ID: <195000.rc990537295@nixpkgs.nixlore.dev>
In-Reply-To: <195000.patch.846c75400ecf@nixpkgs.nixlore.dev>
References: <195000@nixpkgs.nixlore.dev> <195000.patch.846c75400ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195000#discussion_r990537295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/suwidgets/default.nix b/pkgs/applications/radio/suwidgets/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    qtbase
> +    sigutils
> +    fftwSinglePrec
> +  ];
> +
> +  preConfigure = ''
> +    substituteInPlace SuWidgets.pri --replace "PKGCONFIG += sigutils fftw3" "PKGCONFIG += sigutils fftw3f"
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace SuWidgets.pri \
      --replace "PKGCONFIG += sigutils fftw3" "PKGCONFIG += sigutils fftw3f"
  '';

  dontWrapQtApps = true;

  nativeBuildInputs = [
    qmake
    pkg-config
  ];

  buildInputs = [
    qtbase
    sigutils
    fftwSinglePrec
  ];

```
