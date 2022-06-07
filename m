From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.urllib3: mark insecure
Date: Tue, 07 Jun 2022 02:25:54 +0000
Message-ID: <176654.patch.e2e234da31bc@nixpkgs.nixlore.dev>
In-Reply-To: <176654@nixpkgs.nixlore.dev>
References: <176654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176654/commits/e2e234da31bc615d55cd244709405c2dbefb29df
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac4fc73abc159cd8860ce7b61844306335fb3578)
---
 pkgs/development/python-modules/urllib3/2.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3/2.nix b/pkgs/development/python-modules/urllib3/2.nix
index a52e68eac5e3..c23835ce4dc2 100644
--- a/pkgs/development/python-modules/urllib3/2.nix
+++ b/pkgs/development/python-modules/urllib3/2.nix
@@ -77,5 +77,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/shazow/urllib3";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    knownVulnerabilities = [
+      "CVE-2021-33503"
+    ];
   };
 }
