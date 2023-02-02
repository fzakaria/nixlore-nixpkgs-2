From: "emattiza" <emattiza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otel-cli: 0.0.20 -> 0.1.0
Date: Thu, 02 Feb 2023 19:31:46 +0000
Message-ID: <214237.patch.9dafc0d27e3a@nixpkgs.nixlore.dev>
In-Reply-To: <214237@nixpkgs.nixlore.dev>
References: <214237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214237/commits/9dafc0d27e3a7496d453430512e4afd035ddcb61
X-GitHub-Login: emattiza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/otel-cli/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
index 68d89d1a6e4a..251cf113c4e8 100644
--- a/pkgs/tools/misc/otel-cli/default.nix
+++ b/pkgs/tools/misc/otel-cli/default.nix
@@ -1,17 +1,17 @@
-{ lib, bash, buildGoModule, fetchFromGitHub, getent, stdenv }:
+{ lib, bash, buildGoModule, fetchFromGitHub, getent, nix-update-script, stdenv }:
 
 buildGoModule rec {
   pname = "otel-cli";
-  version = "0.0.20";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "equinix-labs";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-bWdkuw0uEE75l9YCo2Dq1NpWXuMH61RQ6p7m65P1QCE=";
+    hash = "sha256-iYlyokBAS5KQUYq83zhKWH/Vulq7prQdceFpeBJN2PI=";
   };
 
-  vendorHash = "sha256-IJ2Gq5z1oNvcpWPh+BMs46VZMN1lHyE+M7kUinTSRr8=";
+  vendorHash = "sha256-5c5uDp5KVo/DYAM5F76ivtT52+lNBheVmjAjmq6EJFk=";
 
   preCheck = ''
     ln -s $GOPATH/bin/otel-cli .
@@ -20,6 +20,8 @@ buildGoModule rec {
       --replace 'const minimumPath = `/bin:/usr/bin`' 'const minimumPath = `${lib.makeBinPath [ getent ]}`'
   '';
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib; {
     homepage = "https://github.com/equinix-labs/otel-cli";
     description = "A command-line tool for sending OpenTelemetry traces";
