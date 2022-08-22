From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Various Python package fixes after the migration to unittestCheckHook
Date: Mon, 22 Aug 2022 12:49:06 +0000
Message-ID: <187778.rc951398886@nixpkgs.nixlore.dev>
In-Reply-To: <187778.patch.9f659b65f8f9@nixpkgs.nixlore.dev>
References: <187778@nixpkgs.nixlore.dev> <187778.patch.9f659b65f8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187778#discussion_r951398886
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cymem/default.nix b/pkgs/development/python-modules/cymem/default.nix
> @@ -2,32 +2,30 @@
> [...]
>      cython
>    ];
> 
> -  prePatch = ''
> -    substituteInPlace setup.py \
> -      --replace "wheel>=0.32.0,<0.33.0" "wheel>=0.31.0"
> -  '';
> +  # ModuleNotFoundError: No module named 'cymem.cymem'

We should probably improve our check hooks by moving out of the source directory. Following is a work-around, but it works because I am using the absolute path to the source here.
```
diff --git a/pkgs/development/python-modules/cymem/default.nix b/pkgs/development/python-modules/cymem/default.nix
index 88e25720109..83f0ae05595 100644
--- a/pkgs/development/python-modules/cymem/default.nix
+++ b/pkgs/development/python-modules/cymem/default.nix
@@ -20,12 +20,12 @@ buildPythonPackage rec {
     cython
   ];
 
-  # ModuleNotFoundError: No module named 'cymem.cymem'
-  doCheck = false;
-
+  preCheck = ''
+    cd $out
+  '';
   checkInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [ "cymem" ];
+  pytestFlagsArray = [ "/build/source" ];
 
   meta = with lib; {
     description = "Cython memory pool for RAII-style memory management";

```
