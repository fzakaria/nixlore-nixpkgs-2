From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx: 30.0.2 -> 30.0.3
Date: Wed, 20 Sep 2023 14:39:28 +0000
Message-ID: <256314.patch.659e2e5f7e88@nixpkgs.nixlore.dev>
In-Reply-To: <256314@nixpkgs.nixlore.dev>
References: <256314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256314/commits/659e2e5f7e883440e3c59cdd0584d2a21e589bfd
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/antonmedv/fx/compare/30.0.2...30.0.3

Changelog: https://github.com/antonmedv/fx/releases/tag/30.0.3
---
 pkgs/development/tools/fx/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/fx/default.nix b/pkgs/development/tools/fx/default.nix
index f0694a6b95a5..872485d8450d 100644
--- a/pkgs/development/tools/fx/default.nix
+++ b/pkgs/development/tools/fx/default.nix
@@ -1,25 +1,16 @@
-{ lib, buildGoModule, fetchFromGitHub, fetchpatch }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
   pname = "fx";
-  version = "30.0.2";
+  version = "30.0.3";
 
   src = fetchFromGitHub {
     owner = "antonmedv";
     repo = pname;
     rev = version;
-    hash = "sha256-dpIkWgABATDyG3pCdeDKVar53eBHFP3f9XNKkTrr96c=";
+    hash = "sha256-bTXxzGf7mXQ0VfAQhaKAOYtOVAEVC71R3eRJej0zfJs=";
   };
 
-  patches = [
-    # fix failing test
-    (fetchpatch {
-      name = "fix-dig-test.patch";
-      url = "https://github.com/antonmedv/fx/commit/adf3775828157d903e3f32ab4023fe750fa85e68.patch";
-      hash = "sha256-/6UfI0IW/+ZbgXi3W6BRTfVPko7V4s/NnaunvLDcw2A=";
-    })
-  ];
-
   vendorHash = "sha256-FyV3oaI4MKl0LKJf23XIeUmvFsa1DvQw2pq5Heza3Ws=";
 
   meta = with lib; {
