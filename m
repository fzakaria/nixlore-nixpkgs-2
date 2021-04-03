From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thrift: mark as insecure
Date: Sat, 03 Apr 2021 12:48:18 +0000
Message-ID: <118399.patch.3d2bd75fc2b4@nixpkgs.nixlore.dev>
In-Reply-To: <118399@nixpkgs.nixlore.dev>
References: <118399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118399/commits/3d2bd75fc2b433a6b4d2b6126f06a9009c8f3af7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://repology.org/project/apache-thrift/cves?version=0.13.0.
---
 pkgs/development/libraries/thrift/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
index 669dff21147e..0ff6112af02f 100644
--- a/pkgs/development/libraries/thrift/default.nix
+++ b/pkgs/development/libraries/thrift/default.nix
@@ -56,5 +56,8 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.bjornfor ];
+    knownVulnerabilities = [
+      "CVE-2020-13949"
+    ];
   };
 }
