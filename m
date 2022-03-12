From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcpdump: Use badPlatforms instead of custom filter
Date: Sat, 12 Mar 2022 18:53:18 +0000
Message-ID: <163888.patch.cd74397f7962@nixpkgs.nixlore.dev>
In-Reply-To: <163888@nixpkgs.nixlore.dev>
References: <163888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163888/commits/cd74397f7962b4ff8f77cb6f822dc9ea4f5df8ee
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/tcpdump/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
index d11462e13ee6..cdb33ab1f1ab 100644
--- a/pkgs/tools/networking/tcpdump/default.nix
+++ b/pkgs/tools/networking/tcpdump/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.tcpdump.org/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ globin ];
-    platforms = with platforms; filter (p: ! elem p darwin) unix;
+    platforms = platforms.unix;
+    badPlatforms = platforms.darwin;
   };
 }
