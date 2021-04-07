From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Wed, 07 Apr 2021 10:56:51 +0000
Message-ID: <114507.rc608549492@nixpkgs.nixlore.dev>
In-Reply-To: <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev> <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#discussion_r608549492
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook python39Packages.setuptools ];
> +
> +  propagatedBuildInputs = with python39Packages; [ pyqt5 py3exiv2 qt5.qtsvg ];
> +
> +  postInstall = ''
> +    install -Dm644 misc/vimiv.desktop $out/applications/vimiv.desktop

```suggestion
    install -Dm644 misc/vimiv.desktop $out/share/applications/vimiv.desktop
```
