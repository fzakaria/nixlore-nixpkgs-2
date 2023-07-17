From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.django-cacheops: fix on darwin
Date: Mon, 17 Jul 2023 09:44:31 +0000
Message-ID: <243941.patch.e86d7c2255cc@nixpkgs.nixlore.dev>
In-Reply-To: <243941@nixpkgs.nixlore.dev>
References: <243941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243941/commits/e86d7c2255cc01a7d684c7e608b138a1d8bdb770
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-cacheops/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
index f7ce71a84f64..566eb06f5043 100644
--- a/pkgs/development/python-modules/django-cacheops/default.nix
+++ b/pkgs/development/python-modules/django-cacheops/default.nix
@@ -55,12 +55,17 @@ buildPythonPackage rec {
 
   preCheck = ''
     redis-server &
+    REDIS_PID=$!
     while ! redis-cli --scan ; do
       echo waiting for redis to be ready
       sleep 1
     done
   '';
 
+  postCheck = ''
+    kill $REDIS_PID
+  '';
+
   DJANGO_SETTINGS_MODULE = "tests.settings";
 
   meta = with lib; {
@@ -69,7 +74,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/Suor/django-cacheops/blob/${version}/CHANGELOG";
     license = licenses.bsd3;
     maintainers = with maintainers; [ onny ];
-    # Times out for unknown reasons
-    broken = stdenv.isDarwin;
   };
 }
