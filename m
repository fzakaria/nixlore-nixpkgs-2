From: "Albin Parou" <fumesover@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/applications/misc/restish/default.nix
Date: Tue, 13 Sep 2022 17:24:45 +0000
Message-ID: <191094.patch.1b2afed62245@nixpkgs.nixlore.dev>
In-Reply-To: <191094@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094/commits/1b2afed62245b6949df599417dc834402a890eed
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/applications/misc/restish/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
index f4f8a07ea7ef..02e069b73f2d 100644
--- a/pkgs/applications/misc/restish/default.nix
+++ b/pkgs/applications/misc/restish/default.nix
@@ -16,6 +16,9 @@ buildGoModule rec {
 
   vendorHash = "sha256-NT928HSXWbxeyT4uunKKTjIsIAGTQtZUFh26WA/wH8Q=";
 
+  passthru.tests.version = testers.testVersion {
+    package = restish;
+  };
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
