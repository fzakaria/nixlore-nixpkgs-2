From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: fix open redirect vulnerability on /new endpoint
Date: Wed, 19 May 2021 19:36:30 +0000
Message-ID: <123719.patch.5947f3bf589c@nixpkgs.nixlore.dev>
In-Reply-To: <123719@nixpkgs.nixlore.dev>
References: <123719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123719/commits/5947f3bf589cde1fcc6b72a04b9bb22883e1ab75
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/prometheus/prometheus/security/advisories/GHSA-vx57-7f4q-fpc7

Fixes: CVE-2021-29622
---
 pkgs/servers/monitoring/prometheus/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index 2852fb2afc29..884e6dff246b 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -37,6 +37,16 @@ in buildGoPackage rec {
       url = "https://github.com/prometheus/prometheus/commit/8b64b70fe4a5aa2877c95aa12c6798b12d3ff7ec.patch";
       sha256 = "sha256-RuXT5pBXv8z6WoE59KNGh+OXr1KGLGWs/n0Hjf4BuH8=";
     })
+    (fetchpatch {
+      # https://github.com/prometheus/prometheus/security/advisories/GHSA-vx57-7f4q-fpc7
+      name = "CVE-2021-29622.patch";
+      url = "https://github.com/prometheus/prometheus/commit/6eeded0fdf760e81af75d9c44ce539ab77da4505.patch";
+      sha256 = "0d5d9r7aswgw3p77bsd4nf58d9nn0cwpvijs6q0rnvcbp84wcil1";
+      excludes = [
+        "CHANGELOG.md"
+        "VERSION"
+      ];
+    })
   ];
 
   postPatch = ''
