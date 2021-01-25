From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentsdb: mark as insecure
Date: Mon, 25 Jan 2021 18:00:00 +0000
Message-ID: <110801.patch.22e5a4c8047f@nixpkgs.nixlore.dev>
In-Reply-To: <110801@nixpkgs.nixlore.dev>
References: <110801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110801/commits/22e5a4c8047f88e9ea485f9fb38efdec1c297eac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenTSDB/opentsdb/issues/2051 has not been addressed yet
(cherry picked from commit 570daf897f9c5a3745f3daa495cd6b80c7f8b830)
---
 pkgs/tools/misc/opentsdb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/opentsdb/default.nix b/pkgs/tools/misc/opentsdb/default.nix
index 3b9623d5ad0a..9a6634fe926b 100644
--- a/pkgs/tools/misc/opentsdb/default.nix
+++ b/pkgs/tools/misc/opentsdb/default.nix
@@ -32,5 +32,8 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21Plus;
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ maintainers.ocharles ];
+    knownVulnerabilities = [
+      "CVE-2020-35476" # https://github.com/OpenTSDB/opentsdb/issues/2051
+    ];
   };
 }
