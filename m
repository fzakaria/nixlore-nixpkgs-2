From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ovito: 3.0.0 -> 3.3.1
Date: Sun, 01 Nov 2020 18:51:49 +0000
Message-ID: <102250.rc515657571@nixpkgs.nixlore.dev>
In-Reply-To: <102250.patch.574c7d9a1dc7@nixpkgs.nixlore.dev>
References: <102250@nixpkgs.nixlore.dev> <102250.patch.574c7d9a1dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102250#discussion_r515657571
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovito/default.nix b/pkgs/development/python-modules/ovito/default.nix
> @@ -1,34 +1,43 @@
> [...]
> +    sha256 = "0rm1qxa0fanaaqg0idr6rf2s2xlbyn1dzjzwh3rddy9mgl60lj2h";
>    };
>  
> -  buildInputs = [ cmake libav netcdf qscintilla zlib boost zlib git fftw hdf5 libssh ];
> -  propagatedBuildInputs = with pythonPackages; [ sphinx numpy sip pyqt5 matplotlib ase ];
> +  buildInputs = [ cmake ffmpeg netcdf qscintilla zlib boost zlib git fftw hdf5 libssh qt5.qtbase qt5.qtsvg ];
> +
> +  propagatedBuildInputs = with python3Packages; [ sphinx numpy sip pyqt5 matplotlib ase ];

```suggestion
  propagatedBuildInputs = with python.pkgs; [ sphinx numpy sip pyqt5 matplotlib ase ];
```
