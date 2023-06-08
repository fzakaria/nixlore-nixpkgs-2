From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotestwaf: 0.4.0 -> 0.4.3
Date: Thu, 08 Jun 2023 22:10:36 +0000
Message-ID: <236746.patch.02f3bd9ef057@nixpkgs.nixlore.dev>
In-Reply-To: <236746@nixpkgs.nixlore.dev>
References: <236746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236746/commits/02f3bd9ef0573b065315233ab1b632aeb8a73405
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wallarm/gotestwaf/compare/refs/tags/v0.4.0...v0.4.3

Changelog: https://github.com/wallarm/gotestwaf/releases/tag/v0.4.3
---
 pkgs/tools/security/gotestwaf/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/gotestwaf/default.nix b/pkgs/tools/security/gotestwaf/default.nix
index 6ff958aa53d4..0ccc2b9c3b1d 100644
--- a/pkgs/tools/security/gotestwaf/default.nix
+++ b/pkgs/tools/security/gotestwaf/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "gotestwaf";
-  version = "0.4.0";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "wallarm";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-waYX7DMyLW0eSzpFRyiCJQdYLFGaAKSlvGYrdcRfCl4=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NalXG4I4BtDU7vfKb4H3gJERDQ92Y/46OWIgdg+7+MA=";
   };
 
   vendorHash = null;
@@ -22,7 +22,7 @@ buildGoModule rec {
   doCheck = false;
 
   ldflags = [
-    "-X github.com/wallarm/gotestwaf/internal/version.Version=v${version}"
+    "-X=github.com/wallarm/gotestwaf/internal/version.Version=v${version}"
   ];
 
   postFixup = ''
@@ -39,6 +39,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Tool for API and OWASP attack simulation";
     homepage = "https://github.com/wallarm/gotestwaf";
+    changelog = "https://github.com/wallarm/gotestwaf/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
