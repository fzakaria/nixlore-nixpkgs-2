From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] Make tests more robust
Date: Sun, 30 Apr 2023 09:11:38 +0000
Message-ID: <229085.patch.0dae5b76cd5f@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/0dae5b76cd5fe8e91c0869122ffceff9870098a6
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/flake-auto-upgrade.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
index b00fd4c5179b..a39338b75221 100644
--- a/nixos/tests/flake-auto-upgrade.nix
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -131,6 +131,9 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
         gitweb.succeed("${pkgs.git}/bin/git config --global user.email \"<>\"")
         gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git commit -m \"Initial commit\"")
         gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git push --set-upstream origin main")
+        gitweb.wait_for_open_port(22)
+        gitweb.wait_for_open_port(80)
+        builderSsh.wait_for_unit("multi-user.target")
         builderSsh.fail("stat /var/lib/flake-auto-upgrade/fakeFlake")
         builderSsh.systemctl("start flake-auto-upgrade")
         # flake is added
@@ -139,10 +142,11 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
         builderSsh.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result1")
         # change own for lighttpd
         gitweb.succeed("chown lighttpd:lighttpd -R ${repohome}")
+        builderHttp.wait_for_unit("multi-user.target")
         builderHttp.systemctl("start flake-auto-upgrade")
         # flake is changed again
         builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/fakeFlake")
-        assert "2 /var/lib/flake-auto-upgrade/repo/fakeFlake" in builderHttp.succeed("wc -l /var/lib/flake-auto-upgrade/repo/fakeFlake")
+        assert "2 /var/lib/flake-auto-upgrade/repo/fakeFlake" in builderHttp.wait_until_succeeds("wc -l /var/lib/flake-auto-upgrade/repo/fakeFlake")
         # attr1 is build
         builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result1")
         builderHttp.succeed("touch /var/lib/flake-auto-upgrade/repo/failFile")
