From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] kicad: add a passthru version test for `kicad-cli`
Date: Tue, 02 May 2023 12:30:28 +0000
Message-ID: <229468.patch.5fac8e17d78e@nixpkgs.nixlore.dev>
In-Reply-To: <229468@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468/commits/5fac8e17d78ef54176bb615d2480166fafed6809
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be the only binary exposed that supports `--version`.
---
 pkgs/applications/science/electronics/kicad/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index a3724eb774f6..220185bf0851 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -24,6 +24,8 @@
 , with3d ? true
 , withI18n ? true
 , srcs ? { }
+
+, testers
 }:
 
 # The `srcs` parameter can be used to override the kicad source code
@@ -205,6 +207,11 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${finalAttrs.base}/share/metainfo $out/share/metainfo
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "kicad-cli --version";
+  };
+
   # can't run this for each pname
   # stable and unstable are in the same versions.nix
   # and kicad-small reuses stable
