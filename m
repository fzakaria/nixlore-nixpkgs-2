From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nfs: fix permissions
Date: Thu, 10 Sep 2020 12:22:04 +0000
Message-ID: <97656.patch.b614a77595ea@nixpkgs.nixlore.dev>
In-Reply-To: <97656@nixpkgs.nixlore.dev>
References: <97656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97656/commits/b614a77595eab4289285e25ccea2bf09c2416f8e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/nfsd.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
index 398ef73449fa..1ae8ffb6de04 100644
--- a/nixos/modules/services/network-filesystems/nfsd.nix
+++ b/nixos/modules/services/network-filesystems/nfsd.nix
@@ -163,10 +163,11 @@ in
     # rpc-statd will drop privileges by changing user from root to the owner of
     # /var/lib/nfs
     systemd.tmpfiles.rules = [
-      "d /var/lib/nfs 0700 ${rpcUser} ${rpcUser} - -"
-    ] ++ map (e:
-      "d /var/lib/nfs/${e} 0755 root root - -"
-    ) [ "recovery" "v4recovery" "sm" "sm.bak" ];
+      "d /var/lib/nfs            0700 ${rpcUser} ${rpcUser} - -"
+      "d /var/lib/nfs/sm         0755 ${rpcUser} nogroup    - -"
+      "d /var/lib/nfs/sm.bak     0755 ${rpcUser} nogroup    - -"
+      "d /var/lib/nfs/v4recovery 0755 root       root       - -"
+    ];
 
     users = {
       groups."${rpcUser}" = {};
