From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add nixos tests
Date: Sat, 02 Sep 2023 15:08:23 +0000
Message-ID: <252001.rc1313862343@nixpkgs.nixlore.dev>
In-Reply-To: <252001.patch.54444b589248@nixpkgs.nixlore.dev>
References: <252001@nixpkgs.nixlore.dev> <252001.patch.54444b589248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252001#discussion_r1313862343
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -669,9 +669,11 @@ in {
>    qboot = handleTestOn ["x86_64-linux" "i686-linux"] ./qboot.nix {};
>    qemu-vm-restrictnetwork = handleTest ./qemu-vm-restrictnetwork.nix {};
>    qemu-vm-volatile-root = runTest ./qemu-vm-volatile-root.nix;
> -  quorum = handleTest ./quorum.nix {};
> -  quake3 = handleTest ./quake3.nix {};
> +  qgis = handleTest ./qgis.nix { qgisPackage = pkgs.qgis; };
> +  qgis-ltr = handleTest ./qgis.nix { qgisPackage = pkgs.qgis; };

```suggestion
  qgis-ltr = handleTest ./qgis.nix { qgisPackage = pkgs.qgis-ltr; };
```
