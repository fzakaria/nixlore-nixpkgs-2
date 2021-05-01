From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] fetchPythonRequirements: add --fail to curl
Date: Sat, 01 May 2021 19:25:08 +0000
Message-ID: <121425.patch.371cd6bffecb@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425/commits/371cd6bffecb0e64cfece6438bfc13d47d63fe7f
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/fetch-python-requirements.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
index 715cd919300e..4dcc6d1c0cd2 100644
--- a/pkgs/development/interpreters/python/fetch-python-requirements.nix
+++ b/pkgs/development/interpreters/python/fetch-python-requirements.nix
@@ -140,7 +140,7 @@ let
 
           # wait for proxy to come up
           while sleep 0.5; do
-            timeout 5 curl --proxy http://localhost:$proxyPort http://pypi.org 2>/dev/null && break
+            timeout 5 curl --fail --proxy http://localhost:$proxyPort http://pypi.org 2>/dev/null && break
           done
 
           mkdir $out
