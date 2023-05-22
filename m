From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opentsdb: add meta.sourceProvenance
Date: Mon, 22 May 2023 20:46:00 +0000
Message-ID: <233495.patch.3a4e027db8c2@nixpkgs.nixlore.dev>
In-Reply-To: <233495@nixpkgs.nixlore.dev>
References: <233495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233495/commits/3a4e027db8c2035f31bf1a49b0f29f457e375d9d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 027a84d6e31be82418a62872eb5d96e93cd0d4e1)
---
 pkgs/tools/misc/opentsdb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/opentsdb/default.nix b/pkgs/tools/misc/opentsdb/default.nix
index 0ad5b060119e..6fdb9fdfa49e 100644
--- a/pkgs/tools/misc/opentsdb/default.nix
+++ b/pkgs/tools/misc/opentsdb/default.nix
@@ -305,6 +305,10 @@ in stdenv.mkDerivation rec {
     homepage = "http://opentsdb.net";
     license = licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode  # maven dependencies
+    ];
     maintainers = [ ];
   };
 }
