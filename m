From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.cloud-init: test changing hostname actually works
Date: Tue, 18 Aug 2020 10:38:27 +0000
Message-ID: <95746.patch.a299fc23515d@nixpkgs.nixlore.dev>
In-Reply-To: <95746@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746/commits/a299fc23515d50d8161027af87b649eca27662d8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cloud-init.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
index d23e9c64b373..a127be6dd85f 100644
--- a/nixos/tests/cloud-init.nix
+++ b/nixos/tests/cloud-init.nix
@@ -48,7 +48,7 @@ in makeTest {
     virtualisation.qemu.options = [ "-cdrom" "${metadataDrive}/metadata.iso" ];
     services.cloud-init.enable = true;
     services.openssh.enable = true;
-
+    networking.hostName = "";
   };
   testScript = ''
     machine.wait_for_unit("cloud-init.service")
@@ -70,5 +70,13 @@ in makeTest {
     machine.succeed(
         "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -o IdentityFile=~/.ssh/id_snakeoil nixos@localhost 'true'"
     )
+
+    # test changing hostname via cloud-init worked
+    assert (
+        machine.succeed(
+            "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -o IdentityFile=~/.ssh/id_snakeoil nixos@localhost 'hostname'"
+        ).strip()
+        == "test"
+    )
   '';
 }
