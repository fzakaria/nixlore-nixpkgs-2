From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] osquery: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:15:07 +0000
Message-ID: <601520.patch.ca771f2d9c2f@nixpkgs.nixlore.dev>
In-Reply-To: <601520@nixpkgs.nixlore.dev>
References: <601520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601520/commits/ca771f2d9c2f629be99b8f1ef77031489777b218
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osquery/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/os/osquery/package.nix b/pkgs/by-name/os/osquery/package.nix
index 80164fc7210c..8283d232800b 100644
--- a/pkgs/by-name/os/osquery/package.nix
+++ b/pkgs/by-name/os/osquery/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   cacert,
   cmake,
   fetchFromGitHub,
@@ -48,6 +49,9 @@ stdenvNoCC.mkDerivation rec {
     ./Remove-git-reset.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     git
@@ -59,6 +63,10 @@ stdenvNoCC.mkDerivation rec {
     removeReferencesTo
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of osqueryctl
+  ];
+
   postPatch = ''
     substituteInPlace cmake/install_directives.cmake --replace "/control" "control"
     substituteInPlace osquery/utils/config/default_paths.h \
