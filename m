From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pynitrokey: support more devices via libnitrokey
Date: Fri, 17 Mar 2023 13:52:52 +0000
Message-ID: <221656.patch.6f037e51aaa4@nixpkgs.nixlore.dev>
In-Reply-To: <221656@nixpkgs.nixlore.dev>
References: <221656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221656/commits/6f037e51aaa47a3d4d54d4739965fea76bd5405f
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libnitrokey is needed to support e.g. Nitrokey Pro devices.
---
 pkgs/tools/security/pynitrokey/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
index 3b143f0f3ff3..9c3eec9e9f3f 100644
--- a/pkgs/tools/security/pynitrokey/default.nix
+++ b/pkgs/tools/security/pynitrokey/default.nix
@@ -1,4 +1,4 @@
-{ python3Packages, lib, nrfutil }:
+{ python3Packages, lib, nrfutil, libnitrokey }:
 
 with python3Packages;
 
@@ -44,6 +44,12 @@ buildPythonApplication rec {
     "typing_extensions"
   ];
 
+  # libnitrokey is not propagated to users of pynitrokey
+  # It is only usable from the wrapped bin/nitropy
+  makeWrapperArgs = [
+    "--set LIBNK_PATH ${lib.makeLibraryPath [ libnitrokey ]}"
+  ];
+
   # no tests
   doCheck = false;
 
