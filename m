From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/lxc-container: update global systemd overrides
Date: Mon, 14 Mar 2022 16:01:35 +0000
Message-ID: <164129.patch.f9fd55d93a3c@nixpkgs.nixlore.dev>
In-Reply-To: <164129@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129/commits/f9fd55d93a3c82bb801b7a8e3a65267a7de63e47
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/lxc-container.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/profiles/lxc-container.nix b/nixos/modules/profiles/lxc-container.nix
index f53d2032be4a..1108ec8eb5c0 100644
--- a/nixos/modules/profiles/lxc-container.nix
+++ b/nixos/modules/profiles/lxc-container.nix
@@ -24,11 +24,15 @@
   };
 
   # Add the overrides from lxd distrobuilder
+  # https://github.com/lxc/distrobuilder/blob/f15eec09df7b04f1bede66b0f31354da66748c9a/distrobuilder/main.go#L622
   systemd.extraConfig = ''
     [Service]
+    ProcSubset=all
     ProtectProc=default
     ProtectControlGroups=no
     ProtectKernelTunables=no
+    NoNewPrivileges=no
+    LoadCredential=
   '';
 
   system.activationScripts.installInitScript = lib.mkForce ''
