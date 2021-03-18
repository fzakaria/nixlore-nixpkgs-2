From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] nixos/github-runner: update ExecStartPre= comment
Date: Thu, 18 Mar 2021 20:01:25 +0000
Message-ID: <116775.patch.320479bf105e@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/320479bf105e4b1b559aae9c27f5b55642751ee9
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/github-runner.nix   | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index eaeaf2398b5f..65fd8a4e72a7 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -127,12 +127,13 @@ in
         ExecStart = "${pkgs.github-runner}/bin/runsvc.sh";
 
         # Does the following, sequentially:
-        # - Transfer ownership of any already existing runner credentials to the
-        #   service user.
-        # - If the configured token changed, unconfigure the previous runner.
+        # - Copy the current and the previous `tokenFile` to the $RUNTIME_DIRECTORY
+        #   and make it accessible to the service user to allow for a content
+        #   comparison.
+        # - If the module configuration or the token has changed, clear the state directory.
         # - Configure the runner.
-        # - Drop privileges to the runner credential files by making them read-only
-        #   for the runner service user.
+        # - Copy the configured `tokenFile` to the $STATE_DIRECTORY and make it
+        #   inaccessible to the service user.
         # - Set up the directory structure by creating the necessary symlinks.
         ExecStartPre =
           let
@@ -172,7 +173,9 @@ in
               # Set `differs = 1` if current and new runner config differ or if `currentConfigPath` does not exist
               ${pkgs.diffutils}/bin/diff -q '${newConfigPath}' "${currentConfigPath}" >/dev/null 2>&1 || differs=1
               # Also trigger a registration if the token content changed
-              ${pkgs.diffutils}/bin/diff -q "$RUNTIME_DIRECTORY"/{${currentConfigTokenFilename},${newConfigTokenFilename}} >/dev/null 2>&1 || differs=1
+              ${pkgs.diffutils}/bin/diff -q \
+                "$RUNTIME_DIRECTORY"/{${currentConfigTokenFilename},${newConfigTokenFilename}} \
+                >/dev/null 2>&1 || differs=1
 
               if [[ -n "$differs" ]]; then
                 echo "Config has changed, removing old runner state."
@@ -257,7 +260,6 @@ in
         NoNewPrivileges = true;
         PrivateDevices = true;
         PrivateMounts = true;
-        PrivateNetwork = false;
         PrivateTmp = true;
         PrivateUsers = true;
         ProtectClock = true;
@@ -274,6 +276,8 @@ in
         RestrictSUIDSGID = true;
         UMask = "0066";
 
+        # Needs network access
+        PrivateNetwork = false;
         # Cannot be true due to Node
         MemoryDenyWriteExecute = false;
       };
