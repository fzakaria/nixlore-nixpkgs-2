From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toot: Add pleroma to passthru.tests
Date: Mon, 07 Aug 2023 22:54:35 +0000
Message-ID: <247829.patch.3166f9570424@nixpkgs.nixlore.dev>
In-Reply-To: <247829@nixpkgs.nixlore.dev>
References: <247829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247829/commits/3166f957042480a2f64a2468fdb9bfad86fb17a1
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pleroma NixOS test uses toot for sending toots against a pleroma
server. A bug in toot could be caught earlier that way.
---
 pkgs/applications/misc/toot/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
index 3d85939b371e..0faa36302fc9 100644
--- a/pkgs/applications/misc/toot/default.nix
+++ b/pkgs/applications/misc/toot/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages }:
+{ lib, fetchFromGitHub, python3Packages, nixosTests }:
 
 python3Packages.buildPythonApplication rec {
   pname = "toot";
@@ -20,6 +20,8 @@ python3Packages.buildPythonApplication rec {
     py.test
   '';
 
+  passthru.tests.toot = nixosTests.pleroma;
+
   meta = with lib; {
     description = "Mastodon CLI interface";
     homepage    = "https://github.com/ihabunek/toot";
