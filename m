From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox: workaround to allow python packageOverrides
Date: Sun, 26 Mar 2023 15:50:38 +0000
Message-ID: <223268.patch.230d506073ff@nixpkgs.nixlore.dev>
In-Reply-To: <223268@nixpkgs.nixlore.dev>
References: <223268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223268/commits/230d506073fffd12051fc30c184fb5dd6f2a1864
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/issues/44426 ("Python's
packageOverrides isn't composable") for why this is a useful
thing to do.
---
 pkgs/servers/web-apps/netbox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
index a30ceae72273..aeeb57fa3792 100644
--- a/pkgs/servers/web-apps/netbox/default.nix
+++ b/pkgs/servers/web-apps/netbox/default.nix
@@ -8,10 +8,10 @@
 , plugins ? ps: [] }:
 
 let
-  py = python3.override {
-    packageOverrides = self: super: {
+  py = python3 // {
+    pkgs = python3.pkgs.overrideScope (self: super: {
       django = super.django_4;
-    };
+    });
   };
 
   extraBuildInputs = plugins py.pkgs;
