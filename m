From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/alps: test login and cookie
Date: Wed, 16 Nov 2022 17:00:10 +0000
Message-ID: <201521.patch.9820effbbaed@nixpkgs.nixlore.dev>
In-Reply-To: <201521@nixpkgs.nixlore.dev>
References: <201521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201521/commits/9820effbbaed11d180c307aa10ed7b82a9948c19
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/alps.nix          | 44 +++++++++++++++++++++++++++++++----
 pkgs/servers/alps/default.nix |  4 +++-
 2 files changed, 43 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/alps.nix b/nixos/tests/alps.nix
index 0a55e9b90cd1..8d7814117df1 100644
--- a/nixos/tests/alps.nix
+++ b/nixos/tests/alps.nix
@@ -2,7 +2,7 @@ let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   domain = certs.domain;
 in
-import ./make-test-python.nix {
+import ./make-test-python.nix ({ pkgs, ... }: {
   name = "alps";
 
   nodes = {
@@ -32,7 +32,7 @@ import ./make-test-python.nix {
       };
     };
 
-    client = { nodes, ... }: {
+    client = { nodes, config, ... }: {
       security.pki.certificateFiles = [
         certs.ca.cert
       ];
@@ -51,6 +51,42 @@ import ./make-test-python.nix {
           port = 465;
         };
       };
+      environment.systemPackages = [
+        (pkgs.writers.writePython3Bin "test-alps-login" { } ''
+          from urllib.request import build_opener, HTTPCookieProcessor, Request
+          from urllib.parse import urlencode, urljoin
+          from http.cookiejar import CookieJar
+
+          baseurl = "http://localhost:${toString config.services.alps.port}"
+          username = "alice"
+          password = "${nodes.server.config.users.users.alice.password}"
+          cookiejar = CookieJar()
+          cookieprocessor = HTTPCookieProcessor(cookiejar)
+          opener = build_opener(cookieprocessor)
+
+          data = urlencode({"username": username, "password": password}).encode()
+          req = Request(urljoin(baseurl, "login"), data=data, method="POST")
+          with opener.open(req) as ret:
+              # Check that the alps_session cookie is set
+              print(cookiejar)
+              assert any(cookie.name == "alps_session" for cookie in cookiejar)
+
+          req = Request(baseurl)
+          with opener.open(req) as ret:
+              # Check that the alps_session cookie is still there...
+              print(cookiejar)
+              assert any(cookie.name == "alps_session" for cookie in cookiejar)
+              # ...and that we have not been redirected back to the login page
+              print(ret.url)
+              assert ret.url == urljoin(baseurl, "mailbox/INBOX")
+
+          req = Request(urljoin(baseurl, "logout"))
+          with opener.open(req) as ret:
+              # Check that the alps_session cookie is now gone
+              print(cookiejar)
+              assert all(cookie.name != "alps_session" for cookie in cookiejar)
+        '')
+      ];
     };
   };
 
@@ -63,6 +99,6 @@ import ./make-test-python.nix {
 
     client.start()
     client.wait_for_unit("alps.service")
-    client.wait_until_succeeds("curl -fvvv -s http://127.0.0.1:1323/", timeout=60)
+    client.succeed("test-alps-login")
   '';
-}
+})
diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
index a2f69473fbaa..e74b308762fa 100644
--- a/pkgs/servers/alps/default.nix
+++ b/pkgs/servers/alps/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromSourcehut }:
+{ lib, buildGoModule, fetchFromSourcehut, nixosTests }:
 
 buildGoModule rec {
   pname = "alps";
@@ -31,6 +31,8 @@ buildGoModule rec {
 
   proxyVendor = true;
 
+  passthru.tests = { inherit(nixosTests) alps; };
+
   meta = with lib; {
     description = "A simple and extensible webmail.";
     homepage = "https://git.sr.ht/~migadu/alps";
