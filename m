From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] Use git reset for updateBranch
Date: Sun, 30 Apr 2023 09:11:41 +0000
Message-ID: <229085.patch.8f5b00a7d768@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/8f5b00a7d768f6d66db5c833b0e5e6b12677a392
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 11 ++++++++---
 nixos/tests/flake-auto-upgrade.nix         |  1 +
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index da02453d0887..7722c6bec296 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -207,10 +207,15 @@ in {
           cd repo || exit
           ${pkgs.git}/bin/git fetch
         fi
-        ${pkgs.git}/bin/git checkout ${cfg.updateBranch} || ${pkgs.git}/bin/git checkout -b ${cfg.updateBranch}
-        ${pkgs.git}/bin/git pull || true
-        ${pkgs.git}/bin/git merge origin/${cfg.mainBranch} || true
         rm -f ./*.log
+        if ${pkgs.git}/bin/git checkout ${cfg.updateBranch};
+        then
+          # We don't pull because a force push could have happend in the meantime
+          ${pkgs.git}/bin/git reset --hard origin/${cfg.updateBranch}
+        else
+          ${pkgs.git}/bin/git checkout -b ${cfg.updateBranch}
+        fi
+        ${pkgs.git}/bin/git merge origin/${cfg.mainBranch} || true
         ${lib.optionalString cfg.updateFlake ''
           ${nixCommand} flake update --commit-lock-file
         ''}
diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
index c6fb0a811cd1..97a4506e92ff 100644
--- a/nixos/tests/flake-auto-upgrade.nix
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -151,6 +151,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
         # attr1 is build
         builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result1")
         builderHttp.succeed("touch /var/lib/flake-auto-upgrade/repo/failFile")
+        builderHttp.sleep(1)
         builderHttp.systemctl("start flake-auto-upgrade")
         # attr2 is build
         builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result2")
