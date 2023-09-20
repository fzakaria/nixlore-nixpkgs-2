From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] goss: use wrapProgram to set $PATH for sh, getent, systemctl
Date: Wed, 20 Sep 2023 10:12:56 +0000
Message-ID: <256287.patch.57be09006fd7@nixpkgs.nixlore.dev>
In-Reply-To: <256287@nixpkgs.nixlore.dev>
References: <256287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256287/commits/57be09006fd7abf9e25fcfce34a840628c140c1a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will fix the failing `command` resource of `goss` which requires
the `sh` binary in the `PATH`.

This happens when running `goss` as SystemD service with a `command`
ressource, in that case, `goss` fails with a `sh: command not found`
error.

See

* https://github.com/goss-org/goss/blob/v0.4.2/system/command_posix.go#L8
* https://github.com/goss-org/goss/blob/v0.4.2/system/service_systemd.go#L37
* https://github.com/goss-org/goss/blob/v0.4.2/system/file.go#L230
---
 pkgs/tools/misc/goss/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
index 1cde0f54841b..dec3a23ffaed 100644
--- a/pkgs/tools/misc/goss/default.nix
+++ b/pkgs/tools/misc/goss/default.nix
@@ -1,8 +1,13 @@
-{ buildGoModule
+{ bash
+, buildGoModule
 , fetchFromGitHub
+, getent
 , goss
-, nix-update-script
 , lib
+, makeWrapper
+, nix-update-script
+, stdenv
+, systemd
 , testers
 }:
 
@@ -26,12 +31,22 @@ buildGoModule rec {
     "-s" "-w" "-X main.version=v${version}"
   ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
   checkFlags = [
     # Prometheus tests are skipped upstream
     # See https://github.com/goss-org/goss/blob/master/ci/go-test.sh
     "-skip" "^TestPrometheus"
   ];
 
+  postInstall = let
+    runtimeDependencies = [ bash getent ]
+      ++ lib.optionals (!stdenv.isDarwin) [ systemd ];
+  in ''
+    wrapProgram $out/bin/goss \
+      --prefix PATH : "${lib.makeBinPath runtimeDependencies}"
+  '';
+
   passthru = {
     tests.version = testers.testVersion {
       command = "goss --version";
