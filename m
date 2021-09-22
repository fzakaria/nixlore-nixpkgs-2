From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] nixos/tests/ec2: fix conflicting option values
Date: Wed, 22 Sep 2021 07:57:22 +0000
Message-ID: <138918.patch.1f826a716452@nixpkgs.nixlore.dev>
In-Reply-To: <138918@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918/commits/1f826a71645203bbf6f6f6ec0d5e6973d7f0464a
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ec2.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index df0672480168..aa3c2b7051f6 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -24,6 +24,11 @@ let
           ln -s vda1 /dev/xvda1
         '';
 
+        # In a NixOS test the serial console is occupied by the "backdoor"
+        # (see testing/test-instrumentation.nix) and is incompatible with
+        # the configuration in virtualisation/amazon-image.nix.
+        systemd.services."serial-getty@ttyS0".enable = mkForce false;
+
         # Needed by nixos-rebuild due to the lack of network
         # access. Determined by trial and error.
         system.extraDependencies = with pkgs; ( [
