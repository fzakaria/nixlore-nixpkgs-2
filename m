From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos.tests.systemd: enable http gateway to ensure it is supported
Date: Sat, 31 Oct 2020 08:33:41 +0000
Message-ID: <102213.patch.71dd0e23540b@nixpkgs.nixlore.dev>
In-Reply-To: <102213@nixpkgs.nixlore.dev>
References: <102213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102213/commits/71dd0e23540be72d27419b9e21f2a0a1f36d45a4
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index dfa16eecfad2..058eebee9762 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -24,6 +24,10 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     services.journald.extraConfig = "Storage=volatile";
     test-support.displayManager.auto.user = "alice";
 
+    # To ensure systemd has been compiled with the
+    # systemd-journal-gatewayd support.
+    services.journald.enableHttpGateway = true;
+
     systemd.shutdown.test = pkgs.writeScript "test.shutdown" ''
       #!${pkgs.runtimeShell}
       PATH=${lib.makeBinPath (with pkgs; [ utillinux coreutils ])}
