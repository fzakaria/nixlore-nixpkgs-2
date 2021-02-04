From: "William O'Hanley" <me@wohanley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goimapnotify: patch sh with runtimeShell
Date: Thu, 04 Feb 2021 00:05:15 +0000
Message-ID: <111844.patch.b2342c9aea5a@nixpkgs.nixlore.dev>
In-Reply-To: <111844@nixpkgs.nixlore.dev>
References: <111844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111844/commits/b2342c9aea5a08394cea069b51bad25b92040abc
X-GitHub-Login: wohanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sh is not on PATH in some environments (see #111688).
---
 pkgs/tools/networking/goimapnotify/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/goimapnotify/default.nix b/pkgs/tools/networking/goimapnotify/default.nix
index 4232a5a4fedd..619e364c884f 100644
--- a/pkgs/tools/networking/goimapnotify/default.nix
+++ b/pkgs/tools/networking/goimapnotify/default.nix
@@ -1,4 +1,4 @@
-{ buildGoPackage, fetchFromGitLab, lib }:
+{ buildGoPackage, fetchFromGitLab, lib, runtimeShell }:
 
 buildGoPackage rec {
   pname = "goimapnotify";
@@ -13,6 +13,10 @@ buildGoPackage rec {
     sha256 = "1d42gd3m2rkvy985d181dbcm5i3f7xsg2z8z6s4bpvw24pfnzs42";
   };
 
+  postPatch = ''
+    substituteInPlace command.go --replace '"sh"' '"${runtimeShell}"'
+  '';
+
   goDeps = ./deps.nix;
 
   meta = with lib; {
