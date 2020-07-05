From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.gdcm: 3.0.6 -> 3.0.7
Date: Sun, 05 Jul 2020 21:24:49 +0000
Message-ID: <92377.rc449920281@nixpkgs.nixlore.dev>
In-Reply-To: <92377.patch.8831dc3c1afc@nixpkgs.nixlore.dev>
References: <92377@nixpkgs.nixlore.dev> <92377.patch.8831dc3c1afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92377#discussion_r449920281
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
> @@ -1,29 +1,37 @@
> [...]
>    cmakeFlags = [
>      "-DGDCM_BUILD_APPLICATIONS=ON"
>      "-DGDCM_BUILD_SHARED_LIBS=ON"
>      "-DGDCM_USE_VTK=ON"
> +  ]
> +  ++ stdenv.lib.optional enablePython [
> +    "-DGDCM_WRAP_PYTHON:BOOL=ON"
>    ];

move the option up
```suggestion
  "-DGDCM_INSTALL_PYTHONMODULE_DIR=${placeholder "out"}/${python.sitePackges}"
  ];
```
