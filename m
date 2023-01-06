From: "micked" <micked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building polars fails with cmake dependency error
Date: Fri, 06 Jan 2023 09:47:41 +0000
Message-ID: <186245.c1373408510@nixpkgs.nixlore.dev>
In-Reply-To: <186245@nixpkgs.nixlore.dev>
References: <186245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186245#issuecomment-1373408510
X-GitHub-Login: micked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's fixed upstream, and it compiles now.

This worked for me:

```
@@ -8,10 +8,10 @@
 }:
 let
   pname = "polars";
-  version = "0.13.19";
+  version = "0.15.13";
   rootSource = fetchzip {
-    url = "https://github.com/pola-rs/${pname}/archive/refs/tags/py-polars-v${version}.tar.gz";
-    sha256 = "sha256-JOHjxTTPzS9Dd/ODp4r0ebU9hEonxrbjURJoq0BQCyI=";
+    url = "https://github.com/pola-rs/${pname}/archive/refs/tags/py-${version}.tar.gz";
+    sha256 = "sha256-bk2opNLN3L+fkzXVfUU5O37UmA27ijmnAElCHjsuI+o=";
   };
 in
 buildPythonPackage {
@@ -21,6 +21,7 @@ buildPythonPackage {
   src = rootSource;
   preBuild = ''
       cd py-polars
+      sed -i 's/version = "0.15.11"/version = "${version}"/g' Cargo.lock
   '';
 
   cargoDeps = rustPlatform.fetchCargoTarball {
@@ -29,10 +30,12 @@ buildPythonPackage {
         cd py-polars
     '';
     name = "${pname}-${version}";
-    sha256 = "sha256-KEt8lITY4El2afuh2cxnrDkXGN3MZgfKQU3Pe2jECF0=";
+    sha256 = "sha256-u7ascftUPz8K+gWwjjxdXXFJf++M+8P9QE/KVJkO5DM=";
   };
   cargoRoot = "py-polars";
 
+  RUSTC_BOOTSTRAP = 1;
+
   nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
```

I don't know whether `RUSTC_BOOTSTRAP = 1;` is a good idea, my experience with Rust is very limited at this point.

`Cargo.lock` also needs a little "patch" for it to work.
