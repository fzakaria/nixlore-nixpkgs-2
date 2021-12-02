From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: downgrade dependencies
Date: Thu, 02 Dec 2021 04:33:28 +0000
Message-ID: <148242.patch.4763215938fa@nixpkgs.nixlore.dev>
In-Reply-To: <148242@nixpkgs.nixlore.dev>
References: <148242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148242/commits/4763215938fa2fc92827458deaae6e7ad17f4bfb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/145602 introduced versions of
aiohttp and async_timeout that are incompatible with Home Assistant and
many of its dependencies.  Since reverting that PR would be a mass
rebuild we only switch back to the old versions for Home Assistant.
---
 pkgs/servers/home-assistant/default.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 0ee7fcd6b315..695febd118c7 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -119,6 +119,28 @@ let
     # Pinned due to API changes in 0.1.0
     (mkOverride "poolsense" "0.0.8" "09y4fq0gdvgkfsykpxnvmfv92dpbknnq5v82spz43ak6hjnhgcyp")
 
+    # PR #145602 broke Home Assistant and many dependencies
+    (mkOverride "async-timeout" "3.0.1"
+      "0c3c816a028d47f659d6ff5c745cb2acf1f966da1fe5c19c77a70282b25f4c5f")
+    (self: super: {
+      aiohttp = super.aiohttp.overridePythonAttrs (old: rec {
+        version = "3.7.4.post0";
+        src = old.src.override {
+          inherit version;
+          sha256 = "493d3299ebe5f5a7c66b9819eacdcfbbaaf1a8e84911ddffcdc48888497afecf";
+        };
+        propagatedBuildInputs = with self; [
+          async-timeout
+          attrs
+          chardet
+          multidict
+          typing-extensions
+          yarl
+        ];
+        doCheck = false;
+      });
+    })
+
     # home-assistant-frontend does not exist in python3.pkgs
     (self: super: {
       home-assistant-frontend = self.callPackage ./frontend.nix { };
@@ -182,7 +204,7 @@ in with py.pkgs; buildPythonApplication rec {
       --replace "bcrypt==3.1.7" "bcrypt" \
       --replace "pip>=8.0.3,<20.3" "pip" \
       --replace "pyyaml==6.0" "pyyaml" \
-      --replace "yarl==1.6.3" "yarl==1.7.0"
+      --replace "yarl==1.6.3" "yarl"
     substituteInPlace tests/test_config.py --replace '"/usr"' '"/build/media"'
   '';
 
