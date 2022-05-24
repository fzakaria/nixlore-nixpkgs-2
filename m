From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpsbabel:_1.7.0_=E2=86=92_1.8.0?=
Date: Tue, 24 May 2022 19:24:07 +0000
Message-ID: <174284.rc880873006@nixpkgs.nixlore.dev>
In-Reply-To: <174284.patch.b39bd462400c@nixpkgs.nixlore.dev>
References: <174284@nixpkgs.nixlore.dev> <174284.patch.b39bd462400c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174284#discussion_r880873006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpsbabel/default.nix b/pkgs/applications/misc/gpsbabel/default.nix
> @@ -1,59 +1,97 @@
> [...]
>  
> -  enableParallelBuilding = true;
> +  buildInputs = [ libusb1 shapelib zlib ]
> +    ++ lib.optional withGUI qtserialport
> +    ++ lib.optional (withGUI && withMapPreview) qtwebengine;
>  
> -  dontWrapQtApps = true;
> +  checkInputs = [ libxml2 which ]; # Avoid ./testo.d/kml.test: line 74: which: command not found. Skipping KML validation phase.

```suggestion
  checkInputs = [ libxml2 which ];
```
which is tiny, no comment required.
