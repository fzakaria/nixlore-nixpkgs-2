From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Update descriptions to use lib.mdDoc
Date: Tue, 07 Jun 2022 10:17:36 +0000
Message-ID: <176691.patch.b3de807a6a69@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/b3de807a6a691c48d433c45437d4192cae8c4818
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/github-runner/options.nix        | 6 +++---
 .../services/continuous-integration/github-runners.nix      | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 9c11b7f9172d..daae32c9e81f 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -104,7 +104,7 @@ with lib;
 
   extraEnvironment = mkOption {
     type = types.attrs;
-    description = ''
+    description = lib.mdDoc ''
       Extra environment variables to set for the runner, as an attrset.
     '';
     example = {
@@ -115,7 +115,7 @@ with lib;
 
   serviceOverrides = mkOption {
     type = types.attrs;
-    description = ''
+    description = lib.mdDoc ''
       Overrides for the systemd service. Can be used to adjust the sandboxing options.
     '';
     example = {
@@ -153,7 +153,7 @@ with lib;
 
   user = mkOption {
     type = types.str;
-    description = ''
+    description = lib.mdDoc ''
       User under which to run the service. If null, will use a systemd dynamic user.
     '';
     default = null;
diff --git a/nixos/modules/services/continuous-integration/github-runners.nix b/nixos/modules/services/continuous-integration/github-runners.nix
index 3e62d29736a0..693dc17076ff 100644
--- a/nixos/modules/services/continuous-integration/github-runners.nix
+++ b/nixos/modules/services/continuous-integration/github-runners.nix
@@ -30,7 +30,7 @@ in
         tokenFile = "/secrets/token2";
       };
     };
-    description = ''
+    description = lib.mdDoc ''
       Multiple GitHub Runners.
     '';
   };
