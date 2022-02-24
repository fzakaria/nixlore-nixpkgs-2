From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xandikos: backport systemd socket activation
Date: Thu, 24 Feb 2022 17:15:23 +0000
Message-ID: <161690.patch.2a04b5f5e9c4@nixpkgs.nixlore.dev>
In-Reply-To: <161690@nixpkgs.nixlore.dev>
References: <161690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161690/commits/2a04b5f5e9c4f21024ae8c2ce2f411183317ce3e
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/jelmer/xandikos/pull/155
---
 pkgs/servers/xandikos/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
index d76f28f99809..39ad90e1c628 100644
--- a/pkgs/servers/xandikos/default.nix
+++ b/pkgs/servers/xandikos/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, fetchpatch
 , python3Packages
 , nixosTests
 }:
@@ -15,6 +16,14 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-KDDk0QSOjwivJFz3vLk+g4vZMlSuX2FiOgHJfDJkpwg=";
   };
 
+  patches = [
+    # add support for systemd socket activation
+    (fetchpatch {
+      url = "https://github.com/jelmer/xandikos/pull/155.diff";
+      sha256 = "sha256-h2E0DSeWMkuUytMiu+uUsEJI22fszNCOxEqvPlXMYek=";
+    })
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     aiohttp
     dulwich
@@ -23,6 +32,7 @@ python3Packages.buildPythonApplication rec {
     jinja2
     multidict
     prometheus-client
+    systemd
   ];
 
   passthru.tests.xandikos = nixosTests.xandikos;
