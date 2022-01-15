From: "Derek Collison" <derek@nats.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add in Derek Collison as additional NATS pkg maintainer
Date: Sat, 15 Jan 2022 17:49:42 +0000
Message-ID: <155136.patch.917456e95f6a@nixpkgs.nixlore.dev>
In-Reply-To: <155136@nixpkgs.nixlore.dev>
References: <155136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155136/commits/917456e95f6a30890eab7b6d4396bee7088305d0
X-GitHub-Login: derekcollison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Derek Collison <derek@nats.io>
---
 maintainers/maintainer-list.nix      | 6 ++++++
 pkgs/servers/nats-server/default.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6851c32430b9..bb098f4aeec3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2729,6 +2729,12 @@
     githubId = 706758;
     name = "Christian Gerbrandt";
   };
+  derekcollison = {
+    email = "derek@nats.io";
+    github = "derekcollison";
+    githubId = 90097;
+    name = "Derek Collison";
+  };
   DerGuteMoritz = {
     email = "moritz@twoticketsplease.de";
     github = "DerGuteMoritz";
diff --git a/pkgs/servers/nats-server/default.nix b/pkgs/servers/nats-server/default.nix
index 2654ea43e7da..10bd3ff98f21 100644
--- a/pkgs/servers/nats-server/default.nix
+++ b/pkgs/servers/nats-server/default.nix
@@ -4,7 +4,7 @@ with lib;
 
 buildGoPackage rec {
   pname   = "nats-server";
-  version = "2.6.0";
+  version = "2.6.6";
 
   goPackagePath = "github.com/nats-io/${pname}";
 
@@ -18,7 +18,7 @@ buildGoPackage rec {
   meta = {
     description = "High-Performance server for NATS";
     license = licenses.asl20;
-    maintainers = [ maintainers.swdunlop ];
+    maintainers = with maintainers; [ swdunlop derekcollison ];
     homepage = "https://nats.io/";
   };
 }
