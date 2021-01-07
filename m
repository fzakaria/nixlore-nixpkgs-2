From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzone: init at 1.2.9
Date: Thu, 07 Jan 2021 16:23:59 +0000
Message-ID: <93917.rc553434655@nixpkgs.nixlore.dev>
In-Reply-To: <93917.patch.50e0de123279@nixpkgs.nixlore.dev>
References: <93917@nixpkgs.nixlore.dev> <93917.patch.50e0de123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93917#discussion_r553434655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/icon-slicer/default.nix b/pkgs/tools/X11/icon-slicer/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  patches = [
> +    (fetchurl {
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/hotspotfix.patch?h=icon-slicer";
> +      sha256 = "1l1dc1x5p4hys02arkmq3x6b1xdi510969d25g928zr4gf4an03h";
> +    })
> +  ];
> +
> +  buildInputs = [ pkg-config gdk-pixbuf popt ];

```suggestion
  nativeBuildsInputs = [ popt pkg-config ]

  buildInputs = [ gdk-pixbuf ];
```
