From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] Add helpful message
Date: Tue, 07 Dec 2021 04:25:07 +0000
Message-ID: <149241.patch.5ddfd956a8b2@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/5ddfd956a8b23535e9b82de564aca1a5a87d1aa6
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 7f9701f605b8..fc1c78d5ef81 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -432,6 +432,7 @@ let
           ''}
             echo "Waiting for your FIDO2 device..."
 
+            echo -n "Enter PIN for authenticator: "
             pin=
             while true; do
                 if [ -e /crypt-ramfs/passphrase ]; then
