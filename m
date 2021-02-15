From: "Leonard Pollak" <leonard.pollak@ipc.uni-tuebingen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ceph: fix ceph.client.extraOptions type
Date: Mon, 15 Feb 2021 13:59:52 +0000
Message-ID: <113203.patch.a9a100adf605@nixpkgs.nixlore.dev>
In-Reply-To: <113203@nixpkgs.nixlore.dev>
References: <113203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113203/commits/a9a100adf605e5e3586401a28a89d64690dace5f
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ceph.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index 632c3fb1059d..d833062c4737 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -316,7 +316,7 @@ in
     client = {
       enable = mkEnableOption "Ceph client configuration";
       extraConfig = mkOption {
-        type = with types; attrsOf str;
+        type = with types; attrsOf (attrsOf str);
         default = {};
         example = ''
           {
