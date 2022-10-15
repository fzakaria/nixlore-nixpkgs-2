From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonInterpreters: don't use with pkgs
Date: Sat, 15 Oct 2022 00:44:19 +0000
Message-ID: <196052.c1279615337@nixpkgs.nixlore.dev>
In-Reply-To: <196052@nixpkgs.nixlore.dev>
References: <196052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196052#issuecomment-1279615337
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this used to fail but now works

```diff
diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
index cc574c58241..81a0f39abfe 100644
--- a/pkgs/development/python-modules/xpybutil/default.nix
+++ b/pkgs/development/python-modules/xpybutil/default.nix
@@ -17,6 +17,10 @@ buildPythonPackage rec {
 
   propagatedNativeBuildInputs = [ xcffib ];
 
+  preBuild = ''
+    python3 --version
+  '';
+
   # no tests
   doCheck = false;
 
```

`pkgsCross.aarch64-multiplatform.python3Packages.xpybutil`

```
python3.10-xpybutil> /nix/store/7xrm67jylq3xbz2iczlw13llachbahwf-stdenv-linux/setup: line 87: /nix/store/lnz01g03dzvgkxqfanvvq5h05r46bffk-python3-aarch64-unknown-linux-gnu-3.10.7/bin/python3: cannot execute binary file: Exec format error
```
