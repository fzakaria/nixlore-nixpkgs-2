From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bambootracker: fix Darwin build
Date: Wed, 17 Feb 2021 17:01:21 +0000
Message-ID: <113415.patch.1518140e2a74@nixpkgs.nixlore.dev>
In-Reply-To: <113415@nixpkgs.nixlore.dev>
References: <113415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113415/commits/1518140e2a74e4a8e9b0bef415d89253dbbcd2a3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf65a2d07b13b93040fad0bb7ddfd2266412fdb7)
---
 pkgs/applications/audio/bambootracker/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
index fc7d05e12237..f725ead566eb 100644
--- a/pkgs/applications/audio/bambootracker/default.nix
+++ b/pkgs/applications/audio/bambootracker/default.nix
@@ -33,6 +33,11 @@ mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace BambooTracker/BambooTracker.pro \
+      --replace '# Temporary known-error downgrades here' 'CPP_WARNING_FLAGS += -Wno-missing-braces'
+  '';
+
   nativeBuildInputs = [ qmake qttools pkg-config ];
 
   buildInputs = [ qtbase ]
