From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Sat, 27 Feb 2021 09:08:40 +0000
Message-ID: <114507.rc584094093@nixpkgs.nixlore.dev>
In-Reply-To: <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev> <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#discussion_r584094093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1pj3gak7nxkw9r9m71zsfvcaq8dk9crbk5rz4n7pravxkl5hs2bg";
> +  };
> +
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook setuptools ];
> +
> +  propagatedBuildInputs = [ pyqt5 py3exiv2 qt5.qtsvg ];

```suggestion
  nativeBuildInputs = [ qt5.wrapQtAppsHook python39Packages.setuptools ];

  propagatedBuildInputs = with python39Packages; [ pyqt5 py3exiv2 qt5.qtsvg ];
```
