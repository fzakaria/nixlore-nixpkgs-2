From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.cifs-utils: remove
Date: Sun, 31 Oct 2021 20:53:16 +0000
Message-ID: <144039.patch.4fa7ac22c48d@nixpkgs.nixlore.dev>
In-Reply-To: <144039@nixpkgs.nixlore.dev>
References: <144039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144039/commits/4fa7ac22c48d78b8cbdd931adcb728289a76a1d8
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was broken on all counts and not included in all-tests.nix, so it was never really executed anyways.
---
 nixos/tests/cifs-utils.nix | 12 ------------
 1 file changed, 12 deletions(-)
 delete mode 100644 nixos/tests/cifs-utils.nix

diff --git a/nixos/tests/cifs-utils.nix b/nixos/tests/cifs-utils.nix
deleted file mode 100644
index 98587b10d941..000000000000
--- a/nixos/tests/cifs-utils.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
-  name = "cifs-utils";
-
-  machine = { pkgs, ... }: { environment.systemPackages = [ pkgs.cifs-utils ]; };
-
-  testScript = ''
-    machine.succeed("smbinfo -h")
-    machine.succeed("smb2-quota -h")
-    assert "${pkgs.cifs-utils.version}" in machine.succeed("cifs.upcall -v")
-    assert "${pkgs.cifs-utils.version}" in machine.succeed("mount.cifs -V")
-  '';
-})
