From: "Evan Mattiza" <emattiza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from SuperSandro2000 code review
Date: Thu, 28 Oct 2021 21:07:22 +0000
Message-ID: <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
In-Reply-To: <143475@nixpkgs.nixlore.dev>
References: <143475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143475/commits/2c888d48f83b10a0860f9db60afe442275e40804
X-GitHub-Login: emattiza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/otel-cli/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
index 0949fe2b4b78..44c976ae3c0d 100644
--- a/pkgs/tools/misc/otel-cli/default.nix
+++ b/pkgs/tools/misc/otel-cli/default.nix
@@ -1,29 +1,34 @@
 { lib, buildGoModule, fetchFromGitHub, getent }:
 
 buildGoModule rec {
-  inherit getent;
   pname = "otel-cli";
   version = "0.0.19";
+
   src = fetchFromGitHub {
     owner = "equinix-labs";
     repo = pname;
     rev = "v${version}";
     sha256 = "sha256-jQKoj55ty68yMDOa7/ulH1xZdI1GUoFyiPWdBHRWDNM=";
   };
+
   checkInputs = [ getent ];
+
   vendorSha256 = "sha256-IJ2Gq5z1oNvcpWPh+BMs46VZMN1lHyE+M7kUinTSRr8=";
+
   preCheck = ''
     # This is necessary due to path hard-coding in the E2E Acceptance Test
     ln -s ${getent}/bin/getent /bin/getent
     # Must build full binary cli app for test run
     go build .
   '';
+
   doCheck = false;
+
   meta = with lib; {
     homepage = "https://github.com/equinix-labs/otel-cli";
     description = "a cli tool for otel instrumenting command line work";
     platforms = ["x86_64-linux" "i686-linux" "aarch64-linux"];
-    license = with licenses; [asl20];
+    license = with licenses; [ asl20 ];
     maintainers = with lib.maintainers; [ emattiza ];
   };
 }
