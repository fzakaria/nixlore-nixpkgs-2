From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sdbus-cpp: remove `with lib`
Date: Sun, 21 May 2023 01:33:29 +0000
Message-ID: <233127.patch.de30a61816ed@nixpkgs.nixlore.dev>
In-Reply-To: <233127@nixpkgs.nixlore.dev>
References: <233127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233127/commits/de30a61816ed805196d9955bcf74ca4c2bc2a53d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sdbus-cpp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index 02feea64a971..06650fce00ad 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -45,9 +45,9 @@ stdenv.mkDerivation rec {
       suffers from a number of (unresolved) bugs, concurrency issues and
       inherent design complexities and limitations.
     '';
+    license = lib.licenses.lgpl2Only;
+    maintainers = [ lib.maintainers.ivar ];
+    platforms = lib.platforms.linux;
     mainProgram = "sdbus-c++-xml2cpp";
-    license = licenses.lgpl2Only;
-    maintainers = [ maintainers.ivar ];
-    platforms = platforms.linux;
   };
 }
