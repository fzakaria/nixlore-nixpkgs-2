From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Sun, 21 Nov 2021 16:28:10 +0000
Message-ID: <145194.c974849390@nixpkgs.nixlore.dev>
In-Reply-To: <145194@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#issuecomment-974849390
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build ".#pkgsCross.aarch64-multiplatform.chickenPackages_5.egg2nix"`


```
chicken-matchable> /nix/store/9wxfxzd1bdfpirvv90nasik7ww10fyqw-stdenv-linux/setup: line 1345: chicken-install: command not found
```

if i do 
```
diff --git a/pkgs/development/compilers/chicken/5/eggDerivation.nix b/pkgs/development/compilers/chicken/5/eggDerivation.nix
index a6d19eaeb13..61a3c92de5a 100644
--- a/pkgs/development/compilers/chicken/5/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/5/eggDerivation.nix
@@ -17,8 +17,8 @@ in
 stdenv.mkDerivation ({
   name = "chicken-${name}";
   propagatedBuildInputs = buildInputs;
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ chicken ];
+  nativeBuildInputs = [ makeWrapper chicken ];
+  buildInputs = [ ];
 
   CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
 
```

then it fails with 
```
chicken-matchable> /nix/store/rc7ny3a5slwxzy3scgrmm8vg7m72birv-chicken-aarch64-unknown-linux-gnu-5.2.0/bin/chicken-install: line 3: /nix/store/rc7ny3a5slwxzy3scgrmm8vg7m72birv-chicken-aarch64-unknown-linux-gnu-5.2.0/bin/.chicken-install-wrapped: cannot execute binary file:Exec format error
```
