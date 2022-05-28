From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniaudicle: stdenv -> gcc10Stdenv
Date: Sat, 28 May 2022 13:43:27 +0000
Message-ID: <175130.patch.892a1a18bc40@nixpkgs.nixlore.dev>
In-Reply-To: <175130@nixpkgs.nixlore.dev>
References: <175130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175130/commits/892a1a18bc40f121c80f234c52b12ca5521a7af7
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdfcf5ff5266..a33fd1f4c5e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28098,7 +28098,10 @@ with pkgs;
 
   mikmod = callPackage ../applications/audio/mikmod { };
 
-  miniaudicle = callPackage ../applications/audio/miniaudicle { };
+  miniaudicle = callPackage ../applications/audio/miniaudicle {
+    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
+    qscintilla-qt4 = if stdenv.cc.isGNU then qscintilla-qt4.override { stdenv = gcc10Stdenv; } else qscintilla-qt4;
+  };
 
   minicom = callPackage ../tools/misc/minicom { };
 
