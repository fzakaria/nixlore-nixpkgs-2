From: "Jonathan Wright" <quaggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/libraries/libnut/default.nix
Date: Sun, 02 Oct 2022 17:33:35 +0000
Message-ID: <194104.patch.c51debb0a1bd@nixpkgs.nixlore.dev>
In-Reply-To: <194104@nixpkgs.nixlore.dev>
References: <194104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194104/commits/c51debb0a1bdb134eb3fa138408fd23f8e170680
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/development/libraries/libnut/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libnut/default.nix b/pkgs/development/libraries/libnut/default.nix
index 6b338eab9e62..aa4641be780f 100644
--- a/pkgs/development/libraries/libnut/default.nix
+++ b/pkgs/development/libraries/libnut/default.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation rec {
   patches = [ ./prefix.patch ];
   dontConfigure = true;
   makeFlags = [ "prefix=$(out)" ];
-  installTargets = "install-libnut";
+  installTargets = [
+    "install-libnut"
+    "install-nututils"
+  ];
 
   meta = with lib; {
     description = "A library to read/write the NUT video container format";
