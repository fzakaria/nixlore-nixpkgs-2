From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27: mark insecure
Date: Wed, 14 Dec 2022 20:59:44 +0000
Message-ID: <206130.patch.8ec62e6387ee@nixpkgs.nixlore.dev>
In-Reply-To: <206130@nixpkgs.nixlore.dev>
References: <206130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206130/commits/8ec62e6387ee868ec851cc5877c58f485f93f4ac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/2.7/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 31798a719ec4..72150f55bec6 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -356,5 +356,8 @@ in with passthru; stdenv.mkDerivation ({
       # Higher priority than Python 3.x so that `/bin/python` points to `/bin/python2`
       # in case both 2 and 3 are installed.
       priority = -100;
+      knownVulnerabilities = [
+        "CVE-2022-45061"
+      ];
     };
   } // crossCompileEnv)
