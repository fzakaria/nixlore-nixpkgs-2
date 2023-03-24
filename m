From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python2Packages.pyjwt: mark insecure
Date: Fri, 24 Mar 2023 16:16:57 +0000
Message-ID: <222909.patch.a7f0b0832f9d@nixpkgs.nixlore.dev>
In-Reply-To: <222909@nixpkgs.nixlore.dev>
References: <222909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222909/commits/a7f0b0832f9da86d25089ea2b4cacdea64072d7f
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 007ffa606906411323ef32448ea97c005cffe597)
---
 pkgs/development/python-modules/pyjwt/1.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyjwt/1.nix b/pkgs/development/python-modules/pyjwt/1.nix
index 285e5e2e7600..9752e879b706 100644
--- a/pkgs/development/python-modules/pyjwt/1.nix
+++ b/pkgs/development/python-modules/pyjwt/1.nix
@@ -34,5 +34,8 @@ buildPythonPackage rec {
     description = "JSON Web Token implementation in Python";
     homepage = "https://github.com/jpadilla/pyjwt";
     license = licenses.mit;
+    knownVulnerabilities = [
+      "CVE-2022-29217"
+    ];
   };
 }
