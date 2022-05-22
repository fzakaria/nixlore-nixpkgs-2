From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] victoriametrics: 1.77.0 -> 1.77.2
Date: Sun, 22 May 2022 22:10:00 +0000
Message-ID: <174053.patch.430d4ff4b86c@nixpkgs.nixlore.dev>
In-Reply-To: <174053@nixpkgs.nixlore.dev>
References: <174053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174053/commits/430d4ff4b86c2182099a14b051a493f841d35ba7
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.77.2

https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.77.1
---
 pkgs/servers/nosql/victoriametrics/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/victoriametrics/default.nix b/pkgs/servers/nosql/victoriametrics/default.nix
index 8e676b5022ae..8607bca6e1a8 100644
--- a/pkgs/servers/nosql/victoriametrics/default.nix
+++ b/pkgs/servers/nosql/victoriametrics/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "VictoriaMetrics";
-  version = "1.77.0";
+  version = "1.77.2";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Ike3yO93q/bna/cnHv1sg+gR7iS9cVmNzLViBsfFdVs=";
+    sha256 = "sha256-S0HXIjZI48A+tMv+gT8UfYqmCI4NOwWAFykfhW73WPc=";
   };
 
   vendorSha256 = null;
@@ -17,7 +17,7 @@ buildGoModule rec {
     # main module (github.com/VictoriaMetrics/VictoriaMetrics) does not contain package
     # github.com/VictoriaMetrics/VictoriaMetrics/app/vmui/packages/vmui/web
     #
-    # This appears to be some of test server for development purposes only.
+    # This appears to be some kind of test server for development purposes only.
     rm -f app/vmui/packages/vmui/web/{go.mod,main.go}
   '';
 
