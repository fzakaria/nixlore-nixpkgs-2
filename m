From: "Patryk Wychowaniec" <wychowaniec.patryk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lxd: disable cgroup v2 when LXD is active
Date: Mon, 04 Jan 2021 10:09:59 +0000
Message-ID: <108380.patch.30ccbe8eec38@nixpkgs.nixlore.dev>
In-Reply-To: <108380@nixpkgs.nixlore.dev>
References: <108380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108380/commits/30ccbe8eec38870db7fc6d1e7c173e92fb835c96
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index 3958fc2c1d7c..103e689abae8 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -100,6 +100,10 @@ in
       packages = [ cfg.lxcPackage ];
     };
 
+    # TODO: remove once LXD gets proper support for cgroupsv2
+    # (currently most of the e.g. CPU accounting stuff doesn't work)
+    systemd.enableUnifiedCgroupHierarchy = false;
+
     systemd.services.lxd = {
       description = "LXD Container Management Daemon";
 
