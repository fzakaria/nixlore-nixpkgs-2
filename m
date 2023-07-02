From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-instrumentation: Start backdoor with sysinit.target
Date: Sun, 02 Jul 2023 19:17:18 +0000
Message-ID: <241156.patch.cf61e64aa534@nixpkgs.nixlore.dev>
In-Reply-To: <241156@nixpkgs.nixlore.dev>
References: <241156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241156/commits/cf61e64aa534bc5e713568693ec80fdc2dadb995
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multi-user.target isn't the only target you might boot. By using
sysinit.target, this gets pulled in by most boot targets.
---
 nixos/modules/testing/test-instrumentation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 6dc4091bad17..dc0909ee8a16 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -14,7 +14,7 @@ in
   config = {
 
     systemd.services.backdoor =
-      { wantedBy = [ "multi-user.target" ];
+      { wantedBy = [ "sysinit.target" ];
         requires = [ "dev-hvc0.device" "dev-${qemu-common.qemuSerialDevice}.device" ];
         after = [ "dev-hvc0.device" "dev-${qemu-common.qemuSerialDevice}.device" ];
         script =
