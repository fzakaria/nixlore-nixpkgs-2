From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opentracker: do not build unnecessary debug binary
Date: Wed, 26 Jan 2022 01:38:30 +0000
Message-ID: <156795.patch.4699dd6b0009@nixpkgs.nixlore.dev>
In-Reply-To: <156795@nixpkgs.nixlore.dev>
References: <156795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156795/commits/4699dd6b00098c48717af6e1a114a73bdd5e7712
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/opentracker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
index 822454611062..aeb904f1af46 100644
--- a/pkgs/applications/networking/p2p/opentracker/default.nix
+++ b/pkgs/applications/networking/p2p/opentracker/default.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation {
   makeFlags = [
     "LIBOWFAT_HEADERS=${libowfat}/include/libowfat"
     "LIBOWFAT_LIBRARY=${libowfat}/lib"
+    "opentracker"
   ];
 
   installPhase = ''
