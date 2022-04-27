From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tkinter: mark broken on platforms with missing binaries
Date: Wed, 27 Apr 2022 04:13:35 +0000
Message-ID: <170565.patch.5ea293f5fd7d@nixpkgs.nixlore.dev>
In-Reply-To: <170565@nixpkgs.nixlore.dev>
References: <170565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170565/commits/5ea293f5fd7dc9ce4fe09ddc199e89354b5b5c37
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tkinter/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index 9f82dee45ef0..4b14f9c1c845 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -25,6 +25,10 @@ buildPythonPackage {
     patchelf --set-rpath $new_rpath $out/${py.sitePackages}/_tkinter*
   '';
 
-  meta = py.meta;
+  meta = py.meta // {
+    # This derivation does not build from source.  The binaries for
+    # Power64 are missing.
+    broken = stdenv.hostPlatform.isPower64;
+  };
 
 }
