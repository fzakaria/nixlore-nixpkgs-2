From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python2Packages.urllib3: mark insecure
Date: Tue, 14 Jun 2022 22:30:18 +0000
Message-ID: <177690.patch.3e0f5acc6eab@nixpkgs.nixlore.dev>
In-Reply-To: <177690@nixpkgs.nixlore.dev>
References: <177690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177690/commits/3e0f5acc6eabef31ffb3d1d2cb6d3eeb93146d64
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac4fc73abc159cd8860ce7b61844306335fb3578)
---
 pkgs/development/python2-modules/urllib3/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python2-modules/urllib3/default.nix b/pkgs/development/python2-modules/urllib3/default.nix
index a52e68eac5e3..c23835ce4dc2 100644
--- a/pkgs/development/python2-modules/urllib3/default.nix
+++ b/pkgs/development/python2-modules/urllib3/default.nix
@@ -77,5 +77,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/shazow/urllib3";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    knownVulnerabilities = [
+      "CVE-2021-33503"
+    ];
   };
 }
