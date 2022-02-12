From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use version=2 for containerd config
Date: Sat, 12 Feb 2022 18:57:53 +0000
Message-ID: <159620.patch.2f17ead67aed@nixpkgs.nixlore.dev>
In-Reply-To: <159620@nixpkgs.nixlore.dev>
References: <159620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159620/commits/2f17ead67aede39438f5c95a1a039b90da7e96a9
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containerd reports

```
WARN[0000] deprecated version : `1`, please switch to version `2`
```

And ignores the nix-generated configuration.
---
 nixos/modules/virtualisation/containerd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
index 898a66e7b04e..ea89a994b172 100644
--- a/nixos/modules/virtualisation/containerd.nix
+++ b/nixos/modules/virtualisation/containerd.nix
@@ -53,6 +53,7 @@ in
     virtualisation.containerd = {
       args.config = toString containerdConfigChecked;
       settings = {
+        version = 2;
         plugins."io.containerd.grpc.v1.cri" = {
          containerd.snapshotter =
            lib.mkIf config.boot.zfs.enabled (lib.mkOptionDefault "zfs");
