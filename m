From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] etcd: use state version
Date: Wed, 17 Nov 2021 01:06:41 +0000
Message-ID: <146331.patch.b0de62f43be7@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/b0de62f43be773223f0365069d0e6865a3c38cb6
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etcd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
index 2658a31350fd..62b6d5a640eb 100644
--- a/nixos/modules/services/misc/etcd.nix
+++ b/nixos/modules/services/misc/etcd.nix
@@ -156,6 +156,15 @@ in {
   };
 
   config = mkIf cfg.enable {
+     services.etcd.package =
+     # Note: when changing the default, make it conditional on
+     # ‘system.stateVersion’ to maintain compatibility with existing
+     # systems!
+     # Remember to change the default version at pkgs/top-level/all-packages.nix too between NixOS versions
+     mkDefault (if versionAtLeast config.system.stateVersion "22.11" then pkgs.etcd_3_5
+           else if versionAtLeast config.system.stateVersion "22.05" then pkgs.etcd_3_3
+           else throw "please set your desired package for state version ${config.system.stateVersion}");
+
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}' 0700 etcd - - -"
     ];
