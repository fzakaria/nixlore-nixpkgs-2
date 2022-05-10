From: "Victor \"multun\" Collod" <victor.collod@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prox-tv: ignore unstable test
Date: Tue, 10 May 2022 09:16:49 +0000
Message-ID: <172309.patch.4a3bbec489c0@nixpkgs.nixlore.dev>
In-Reply-To: <172309@nixpkgs.nixlore.dev>
References: <172309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172309/commits/4a3bbec489c0e076a807ccf6d877662547ea2ad9
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prox-tv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/prox-tv/default.nix b/pkgs/development/python-modules/prox-tv/default.nix
index 0aaf105a52f5..1202d45efa4a 100644
--- a/pkgs/development/python-modules/prox-tv/default.nix
+++ b/pkgs/development/python-modules/prox-tv/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage {
 
   # this test is known to fail on darwin
   checkPhase = ''
-    nosetests ${lib.optionalString stdenv.isDarwin " --exclude=test_tv2_1d"}
+    nosetests --exclude=test_tvp_1d ${lib.optionalString stdenv.isDarwin " --exclude=test_tv2_1d"}
   '';
 
   propagatedNativeBuildInputs = [ cffi ];
