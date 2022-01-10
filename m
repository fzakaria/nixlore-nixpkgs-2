From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] Update nixos/modules/system/boot/networkd.nix
Date: Mon, 10 Jan 2022 00:05:22 +0000
Message-ID: <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/94bae00848d96cd31bdf96e81cb60922f90da513
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index bc4f1cb64158..3b9e31c0bab7 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -104,6 +104,8 @@ let
           "BroadcastMulticastQueueLength"
         ])
         (assertValueOneOf "Mode" ["private" "vepa" "bridge" "passthru" "source"])
+        (assertInt "BroadcastMulticastQueueLength")
+        (assertRange "BroadcastMulticastQueueLength" 0 4294967294)
       ];
 
       ipvlanChecks = [
