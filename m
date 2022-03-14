From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/lxc-container: instantiate systemd template container-getty for e.g. proxmox
Date: Mon, 14 Mar 2022 16:01:33 +0000
Message-ID: <164129.patch.bb6630de35df@nixpkgs.nixlore.dev>
In-Reply-To: <164129@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129/commits/bb6630de35dfb457f81441f65fa7e67126f4da43
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/lxc-container.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/lxc-container.nix b/nixos/modules/profiles/lxc-container.nix
index 57186cc418a4..f53d2032be4a 100644
--- a/nixos/modules/profiles/lxc-container.nix
+++ b/nixos/modules/profiles/lxc-container.nix
@@ -42,4 +42,6 @@
     "sys-kernel-debug.mount"
   ];
 
+  systemd.services."container-getty@1".wantedBy = [ "getty.target" ];
+
 }
