From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shiny: pass pytest -o options as single arguments
Date: Sun, 13 Dec 2026 04:50:55 +0000
Message-ID: <601678.patch.77b5cab14af1@nixpkgs.nixlore.dev>
In-Reply-To: <601678@nixpkgs.nixlore.dev>
References: <601678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601678/commits/77b5cab14af1beed9cfce038c2c2ed29bc0f2f53
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiny/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 7fbb4164db45..627f6d4267d6 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -119,8 +119,8 @@ buildPythonPackage (finalAttrs: {
     # ERROR: 'fixture' is not a valid asyncio_default_fixture_loop_scope.
     # Valid scopes are: function, class, module, package, session.
     # https://github.com/pytest-dev/pytest-asyncio/issues/924
-    "-o asyncio_mode=auto"
-    "-o asyncio_default_fixture_loop_scope=function"
+    "-oasyncio_mode=auto"
+    "-oasyncio_default_fixture_loop_scope=function"
   ];
 
   env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
