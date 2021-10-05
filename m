From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/79] nixos/qemu-vm: fix manual evaluation
Date: Tue, 05 Oct 2021 19:47:13 +0000
Message-ID: <140669.patch.feffb03caf67@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/feffb03caf67a16d523dd56a5b58d13fd3387171
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 4d5471bc364c..bc8cafd77c69 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -677,6 +677,7 @@ in
     virtualisation.persistentBootDisk =
       mkOption {
         default = false;
+        type = types.bool;
         description = ''
           If enabled, changes written to <filename>/boot</filename> will be
           synced back to <filename>$TMPDIR/disk.img</filename>.
