From: "Max Fan" <git@max.fan>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] borgmatic: comply with EditorConfig linting rules
Date: Tue, 03 Jan 2023 04:18:20 +0000
Message-ID: <208841.patch.4bede238fb18@nixpkgs.nixlore.dev>
In-Reply-To: <208841@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841/commits/4bede238fb187e8ff651e06a5a973c52a904a0a8
X-GitHub-Login: InnovativeInventor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 6 +++---
 pkgs/tools/backup/borgmatic/default.nix     | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 9367e1e0876c..9f670237160a 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -14,9 +14,9 @@ in {
       default = "daily";
       type = types.str;
       description = lib.mdDoc ''
-        Frequency at which borgmatic should be run. See 
-	https://man7.org/linux/man-pages/man7/systemd.time.7.html for 
-	options.
+        Frequency at which borgmatic should be run. See
+        https://man7.org/linux/man-pages/man7/systemd.time.7.html for
+        options.
       '';
     };
 
diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
index ddbe5a565d84..dd245ffcda28 100644
--- a/pkgs/tools/backup/borgmatic/default.nix
+++ b/pkgs/tools/backup/borgmatic/default.nix
@@ -34,10 +34,10 @@ python3Packages.buildPythonApplication rec {
 
     mkdir -p $out/lib/systemd/system
     substitute sample/systemd/borgmatic.service \
-               $out/lib/systemd/system/borgmatic.service \
-               --replace /root/.local/bin/borgmatic $out/bin/borgmatic \
-               --replace systemd-inhibit ${systemd}/bin/systemd-inhibit \
-               --replace sleep ${coreutils}/bin/sleep
+      $out/lib/systemd/system/borgmatic.service \
+      --replace /root/.local/bin/borgmatic $out/bin/borgmatic \
+      --replace systemd-inhibit ${systemd}/bin/systemd-inhibit \
+      --replace sleep ${coreutils}/bin/sleep
   '';
 
   passthru.tests.version = testers.testVersion { package = borgmatic; };
