From: "loli" <loli@headpats.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-dyndns: use toPythonApplication fixes #198736
Date: Mon, 31 Oct 2022 01:09:31 +0000
Message-ID: <198739.patch.81bc5f7e4f9d@nixpkgs.nixlore.dev>
In-Reply-To: <198739@nixpkgs.nixlore.dev>
References: <198739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198739/commits/81bc5f7e4f9d0386d2be6773336b43c54098854e
X-GitHub-Login: Francesco149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cloudflare-dyndns/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                            | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cloudflare-dyndns/default.nix b/pkgs/applications/networking/cloudflare-dyndns/default.nix
index 9b5abcbcbf39..b0cbab4adeef 100644
--- a/pkgs/applications/networking/cloudflare-dyndns/default.nix
+++ b/pkgs/applications/networking/cloudflare-dyndns/default.nix
@@ -1,5 +1,5 @@
 { lib
-, buildPythonApplication
+, buildPythonPackage
 , attrs
 , click
 , cloudflare
@@ -11,7 +11,7 @@
 , requests
 }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "cloudflare-dyndns";
   version = "4.1";
   format = "pyproject";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc860b31194c..0d60542528aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3429,7 +3429,7 @@ with pkgs;
 
   cloudflared = callPackage ../applications/networking/cloudflared { };
 
-  cloudflare-dyndns = python3Packages.cloudflare-dyndns;
+  cloudflare-dyndns = with python3Packages; toPythonApplication cloudflare-dyndns;
 
   cloudmonkey = callPackage ../tools/virtualization/cloudmonkey { };
 
