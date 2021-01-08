From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] envoy, pomerium: add Pomerium NixOS test to passthru.tests
Date: Fri, 08 Jan 2021 03:06:11 +0000
Message-ID: <108745.patch.f081b0c9bb61@nixpkgs.nixlore.dev>
In-Reply-To: <108745@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745/commits/f081b0c9bb61823db8416482bd32906a9e2f8148
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/envoy/default.nix    | 6 ++++++
 pkgs/servers/http/pomerium/default.nix | 5 +++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
index 3a4535281513..e6ecbb868603 100644
--- a/pkgs/servers/http/envoy/default.nix
+++ b/pkgs/servers/http/envoy/default.nix
@@ -6,6 +6,7 @@
 , go
 , ninja
 , python3
+, nixosTests
 }:
 
 let
@@ -110,6 +111,11 @@ buildBazelPackage rec {
     "--cxxopt=-Wno-uninitialized"
   ];
 
+  passthru.tests = {
+    # No tests for Envoy itself (yet), but it's tested as a core component of Pomerium.
+    inherit (nixosTests) pomerium;
+  };
+
   meta = with lib; {
     homepage = "https://envoyproxy.io";
     description = "Cloud-native edge and service proxy";
diff --git a/pkgs/servers/http/pomerium/default.nix b/pkgs/servers/http/pomerium/default.nix
index 5d2f96da022e..20b339967db3 100644
--- a/pkgs/servers/http/pomerium/default.nix
+++ b/pkgs/servers/http/pomerium/default.nix
@@ -3,6 +3,7 @@
 , lib
 , envoy
 , zip
+, nixosTests
 }:
 
 let
@@ -65,6 +66,10 @@ buildGoModule rec {
     install -Dm0755 $GOPATH/bin/pomerium-cli $out/bin/pomerium-cli
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) pomerium;
+  };
+
   meta = with lib; {
     homepage = "https://pomerium.io";
     description = "Authenticating reverse proxy";
