From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update pkgs/development/interpreters/python/fetch-python-requirements.nix
Date: Sat, 01 May 2021 19:25:11 +0000
Message-ID: <121425.patch.9b217a9535ac@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425/commits/9b217a9535acef984fda0a839b207212beffb4df
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../interpreters/python/fetch-python-requirements.nix          | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
index 59387fb25c2e..154bdd74596c 100644
--- a/pkgs/development/interpreters/python/fetch-python-requirements.nix
+++ b/pkgs/development/interpreters/python/fetch-python-requirements.nix
@@ -141,7 +141,7 @@ let
 
           # wait for proxy to come up
           while sleep 0.5; do
-            timeout 5 curl --fail --proxy http://localhost:$proxyPort http://pypi.org 2>/dev/null && break
+            timeout 5 curl -fLsS --proxy http://localhost:$proxyPort http://pypi.org && break
           done
 
           mkdir $out
@@ -177,4 +177,3 @@ let
 in
 
 fetchPythonRequirements
-
