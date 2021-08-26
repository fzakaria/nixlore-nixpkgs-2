From: "workflow" <4farlion@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Improve comment on test disabling
Date: Thu, 26 Aug 2021 11:29:12 +0000
Message-ID: <135778.patch.fda6eaff8883@nixpkgs.nixlore.dev>
In-Reply-To: <135778@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778/commits/fda6eaff88831e712f9e0aff53280c485c86cd73
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/rover/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
index 2f15a7ccab94..ea1113f8431b 100644
--- a/pkgs/development/web/rover/default.nix
+++ b/pkgs/development/web/rover/default.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
   passAsFile = [ "apolloSchema" ];
   patches = [ ./patches/disable-dynamic-schema-fetching.patch ];
 
-  # Disable tests for now
+  # Tests currently contain some impurities fetched over the network and I'm too lazy to fix that
   doCheck = false;
 
   # Turn off features that depend on v8 which tries to download a bunch of stuff
