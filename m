From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.forgit: unstable-2022-10-14 -> 23.04.0
Date: Tue, 04 Apr 2023 13:19:46 +0000
Message-ID: <224652.patch.4ba49ea2b8ab@nixpkgs.nixlore.dev>
In-Reply-To: <224652@nixpkgs.nixlore.dev>
References: <224652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224652/commits/4ba49ea2b8abb80fd4ee28f169a0d829f9036fa7
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wfxr/forgit/compare/2872548075e63bc83a0b960e2813b16571998563...23.04.0
---
 pkgs/shells/fish/plugins/forgit.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/shells/fish/plugins/forgit.nix b/pkgs/shells/fish/plugins/forgit.nix
index 3c746c6fd612..80a40aff0e99 100644
--- a/pkgs/shells/fish/plugins/forgit.nix
+++ b/pkgs/shells/fish/plugins/forgit.nix
@@ -1,22 +1,20 @@
-{ lib, buildFishPlugin, fetchFromGitHub, git, fzf }:
+{ lib, buildFishPlugin, fetchFromGitHub }:
 
 buildFishPlugin rec {
   pname = "forgit";
-  version = "unstable-2022-10-14";
-
-  preFixup = ''
-    substituteInPlace $out/share/fish/vendor_conf.d/forgit.plugin.fish \
-      --replace "fzf " "${fzf}/bin/fzf " \
-      --replace "git " "${git}/bin/git "
-  '';
+  version = "23.04.0";
 
   src = fetchFromGitHub {
     owner = "wfxr";
     repo = "forgit";
-    rev = "2872548075e63bc83a0b960e2813b16571998563";
-    sha256 = "sha256-NKL4c4k9Nath8NQ3sWUTGUzp517jRX4v0qVaKMJSMrw=";
+    rev = version;
+    sha256 = "sha256-3lvYIuzuJw0CQlaAQG6hAyfUgSXM+3BOmKRVDNFUN/U=";
   };
 
+  postInstall = ''
+    cp -r bin $out/share/fish/vendor_conf.d/
+  '';
+
   meta = with lib; {
     description = "A utility tool powered by fzf for using git interactively.";
     homepage = "https://github.com/wfxr/forgit";
