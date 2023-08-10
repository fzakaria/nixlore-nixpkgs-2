From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: relax numba version
Date: Thu, 10 Aug 2023 08:25:32 +0000
Message-ID: <248314.c1672784748@nixpkgs.nixlore.dev>
In-Reply-To: <248314@nixpkgs.nixlore.dev>
References: <248314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248314#issuecomment-1672784748
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to use something like this to spare some of the patches maybe?

```diff
diff --git i/pkgs/development/python-modules/numba/default.nix w/pkgs/development/python-modules/numba/default.nix
index da0f72a43375..61dd95b582b6 100644
--- i/pkgs/development/python-modules/numba/default.nix
+++ w/pkgs/development/python-modules/numba/default.nix
@@ -52,6 +52,10 @@ in buildPythonPackage rec {
     hash = "sha256-Wm1sV4uS/Xkz1BkT2xNmwgBZS0X8YziC6jlbfolXGB8=";
   };
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
+  preConfigure = ''
+    substituteInPlace numba/_version.py \
+      --replace 'git_refnames = ""' 'git_refnames = "0.58.0-rc"'
+  '';
 
   nativeBuildInputs = [
     numpy
```

If not, then this PR looks mostly good, (although I would rephrase some of the comments).
