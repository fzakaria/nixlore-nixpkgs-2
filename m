From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerobin: fix build
Date: Fri, 05 Nov 2021 07:24:34 +0000
Message-ID: <144691.rc743434026@nixpkgs.nixlore.dev>
In-Reply-To: <144691.patch.0bbc02446218@nixpkgs.nixlore.dev>
References: <144691@nixpkgs.nixlore.dev> <144691.patch.0bbc02446218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144691#discussion_r743434026
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
> @@ -1,10 +1,28 @@
> [...]
> +      bleach = super.bleach.overridePythonAttrs (oldAttrs: rec {
> +        version = "3.3.1";
> +
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          sha256 = "sha256-MGSDpal5VHQWCtV/zj3dG1BVHpge7Y4VpYLTTO8oqvo=";
> +        };
> +      });

AFAICS `zerobin` is working with `bleach` 4.1.0 (the current version in Nixpkgs), so it's cleaner to just relax the upper constraint below:
```diff
diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
index 16a52d67045..56d5274751f 100644
--- a/pkgs/applications/networking/zerobin/default.nix
+++ b/pkgs/applications/networking/zerobin/default.nix
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
     # relax version constraints of some dependencies
     substituteInPlace setup.cfg \
       --replace "clize==4.1.1" "clize" \
-      --replace "bleach==3.1.5" "bleach>=3.1.5,<4" \
+      --replace "bleach==3.1.5" "bleach>=3.1.5,<5" \
       --replace "bottle==0.12.18" "bottle>=0.12.18,<1" \
       --replace "Paste==3.4.3" "Paste>=3.4.3,<4"
   '';
```
