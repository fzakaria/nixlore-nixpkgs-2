From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mate-common: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:03:39 +0000
Message-ID: <598335.patch.e40de36b7e8b@nixpkgs.nixlore.dev>
In-Reply-To: <598335@nixpkgs.nixlore.dev>
References: <598335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598335/commits/e40de36b7e8b57518b04cfe9f2a5c96124cf9219
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206150339.0h43X2V-Car8AMzKFT6qrwsDj-zD-ajKhKJHHuuH-QI@z>

---
 pkgs/by-name/ma/mate-common/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/mate-common/package.nix b/pkgs/by-name/ma/mate-common/package.nix
index 9d0a13a84cc9..4cb7b1562e3b 100644
--- a/pkgs/by-name/ma/mate-common/package.nix
+++ b/pkgs/by-name/ma/mate-common/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  bashNonInteractive,
   gitUpdater,
 }:
 
@@ -14,6 +15,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sha256 = "QrfCzuJo9x1+HBrU9pvNoOzWVXipZyIYfGt2N40mugo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of mate-autogen and mate-doc-common
+  buildInputs = [ bashNonInteractive ];
+
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
