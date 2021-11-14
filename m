From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos: add documentation note to systemd listenStreams
Date: Sun, 14 Nov 2021 20:00:03 +0000
Message-ID: <146011.patch.a1dfbf6bec82@nixpkgs.nixlore.dev>
In-Reply-To: <146011@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011/commits/a1dfbf6bec8272196a27717f091a0f60d9f6866c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/u9fs.nix | 2 +-
 nixos/modules/system/boot/systemd-unit-options.nix  | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/u9fs.nix b/nixos/modules/services/network-filesystems/u9fs.nix
index 77961b78cadb..8062137a33c3 100644
--- a/nixos/modules/services/network-filesystems/u9fs.nix
+++ b/nixos/modules/services/network-filesystems/u9fs.nix
@@ -23,7 +23,7 @@ in
         example = [ "192.168.16.1:564" ];
         description = ''
           Sockets to listen for clients on.
-          See <command>man 5 systemd.socket</command> for socket syntax.
+          See <xref linkend="opt-systemd.sockets._name_.listenStreams"/>.
         '';
       };
 
diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 4154389b2ce5..8361d7752142 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -383,6 +383,7 @@ in rec {
       description = ''
         For each item in this list, a <literal>ListenStream</literal>
         option in the <literal>[Socket]</literal> section will be created.
+        See <command>man 5 systemd.socket</command> for socket syntax.
       '';
     };
 
