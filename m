From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: gross hack for staging-next to fix scipy **revert this when merging staging-next to staging**
Date: Sat, 08 Apr 2023 09:12:47 +0000
Message-ID: <225273.c1500832551@nixpkgs.nixlore.dev>
In-Reply-To: <225273@nixpkgs.nixlore.dev>
References: <225273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225273#issuecomment-1500832551
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of temporary hacks this one worked for me:
```diff
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -56,4 +56,6 @@ buildPythonPackage rec {
   '';
 
+  NIX_LDFLAGS = "-L${stdenv.cc.cc.lib}/lib";
+
   doCheck = !stdenv.isAarch64;
 
```
(It would probably need adding a condition on `stdenv.cc.isGNU`.)
