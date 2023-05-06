From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Fix lvm2 sd stage 1 tests
Date: Sat, 06 May 2023 16:34:05 +0000
Message-ID: <230366.patch.70660b7b43a6@nixpkgs.nixlore.dev>
In-Reply-To: <230366@nixpkgs.nixlore.dev>
References: <230366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230366/commits/70660b7b43a69317ee78bcc9342e9164d03a77bd
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lvm2/systemd-stage-1.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/lvm2/systemd-stage-1.nix b/nixos/tests/lvm2/systemd-stage-1.nix
index b711cd22d7f4..656fb783a935 100644
--- a/nixos/tests/lvm2/systemd-stage-1.nix
+++ b/nixos/tests/lvm2/systemd-stage-1.nix
@@ -64,6 +64,8 @@ in import ../make-test-python.nix ({ pkgs, ... }: {
     virtualisation = {
       emptyDiskImages = [ 8192 8192 ];
       useBootLoader = true;
+      useNixStoreImage = false;
+      mountHostNixStore = true;
       useEFIBoot = true;
     };
     boot.loader.systemd-boot.enable = true;
