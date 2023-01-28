From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octoprint: add tmpfile.d rule for read-access to /dev/vchiq for vcgencmd
Date: Sat, 28 Jan 2023 18:39:33 +0000
Message-ID: <213201.patch.bb15c32c7129@nixpkgs.nixlore.dev>
In-Reply-To: <213201@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201/commits/bb15c32c71292e21a0bc7349a4f9ad96f4cb5919
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #210629

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 nixos/modules/services/misc/octoprint.nix    | 3 +++
 pkgs/applications/misc/octoprint/default.nix | 5 +++++
 2 files changed, 8 insertions(+)

diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
index c216c6fa2b77..43e0ce0c21d3 100644
--- a/nixos/modules/services/misc/octoprint.nix
+++ b/nixos/modules/services/misc/octoprint.nix
@@ -106,6 +106,9 @@ in
 
     systemd.tmpfiles.rules = [
       "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"
+      # this will allow octoprint access to raspberry specific hardware to check for throttling
+      # read-only will not work: "VCHI initialization failed" error
+      "a /dev/vchiq - - - - u:octoprint:rw"
     ];
 
     systemd.services.octoprint = {
diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 4b445c6b3083..91c1480d33a9 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -82,6 +82,10 @@ let
 
               # requires octoprint itself during tests
               doCheck = false;
+              postPatch = ''
+                substituteInPlace octoprint_pi_support/__init__.py \
+                  --replace /usr/bin/vcgencmd ${self.pkgs.libraspberrypi}/bin/vcgencmd
+              '';
             };
           }
         )
@@ -209,6 +213,7 @@ let
                 rm pytest.ini
               '';
 
+
               disabledTests = [
                 "test_check_setup" # Why should it be able to call pip?
               ] ++ lib.optionals stdenv.isDarwin [
