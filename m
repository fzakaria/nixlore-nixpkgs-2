From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python310Packages.vyper: mark insecure
Date: Wed, 22 Jun 2022 20:25:20 +0000
Message-ID: <178631.patch.9291a7a27fe4@nixpkgs.nixlore.dev>
In-Reply-To: <178631@nixpkgs.nixlore.dev>
References: <178631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178631/commits/9291a7a27fe4576e731e4bc68b621e099dfad50b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 587c6869266d1e6b2471d50fa2cd7d2564a5835f)
---
 pkgs/development/compilers/vyper/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
index 4308710717ac..061229e39f47 100644
--- a/pkgs/development/compilers/vyper/default.nix
+++ b/pkgs/development/compilers/vyper/default.nix
@@ -51,5 +51,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/vyperlang/vyper";
     license = licenses.asl20;
     maintainers = with maintainers; [ siraben ];
+    knownVulnerabilities = [
+      "CVE-2022-29255"
+    ];
   };
 }
