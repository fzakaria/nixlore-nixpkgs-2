From: "renesat" <smol.ivan97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.osqp: fix deprecated np.int
Date: Thu, 20 Jul 2023 17:16:30 +0000
Message-ID: <244529.patch.cf1aab57352d@nixpkgs.nixlore.dev>
In-Reply-To: <244529@nixpkgs.nixlore.dev>
References: <244529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244529/commits/cf1aab57352dcb0b22d50e2f4ae526a61b5bef6e
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osqp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
index 7f15cc189832..395034b3cae6 100644
--- a/pkgs/development/python-modules/osqp/default.nix
+++ b/pkgs/development/python-modules/osqp/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     sed -i 's/sp.random/np.random/g' src/osqp/tests/*.py
+    sed -i 's/np.int)/int)/g' src/osqp/*.py
   '';
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
