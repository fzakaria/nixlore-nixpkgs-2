From: "Edward Kimber" <ekimber@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bisq-desktop: Make JAVA_TOOL_OPTIONS customizable Allow the user to modify Java options used by the bisq-desktop launcher.
Date: Thu, 08 Dec 2022 16:50:28 +0000
Message-ID: <205153.patch.7e10a600c24c@nixpkgs.nixlore.dev>
In-Reply-To: <205153@nixpkgs.nixlore.dev>
References: <205153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205153/commits/7e10a600c24c4c31cdfba21c672ff8885c14cbb7
X-GitHub-Login: ekimber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bisq-desktop/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
index 05542ef4c24e..37c782c4e043 100644
--- a/pkgs/applications/blockchains/bisq-desktop/default.nix
+++ b/pkgs/applications/blockchains/bisq-desktop/default.nix
@@ -12,9 +12,11 @@
 , tor
 , zip
 , xz
+, javaToolOptsFunc ? x: x
 }:
 
 let
+  javaToolOptions = javaToolOptsFunc [ "-XX:+UseG1GC" "-XX:MaxHeapFreeRatio=10" "-XX:MinHeapFreeRatio=5" "-XX:+UseStringDeduplication" ];
   bisq-launcher = writeScript "bisq-launcher" ''
     #! ${bash}/bin/bash
 
@@ -22,8 +24,7 @@ let
     # runtime dependency; The Tor binary is in a *.jar file,
     # whereas Nix only scans for hashes in uncompressed text.
     # ${bisq-tor}
-
-    JAVA_TOOL_OPTIONS="-XX:+UseG1GC -XX:MaxHeapFreeRatio=10 -XX:MinHeapFreeRatio=5 -XX:+UseStringDeduplication" bisq-desktop-wrapped "$@"
+    JAVA_TOOL_OPTIONS="${toString javaToolOptions}" bisq-desktop-wrapped "$@"
   '';
 
   bisq-tor = writeScript "bisq-tor" ''
