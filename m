From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] Syntax fix
Date: Tue, 07 Dec 2021 04:25:23 +0000
Message-ID: <149241.patch.4a2b3a2950b9@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/4a2b3a2950b9371ebe3cb49592a2064e8656fa37
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index d85219a5a76d..4baff9a02051 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -464,9 +464,7 @@ let
           echo "No FIDO2 key found, falling back to normal open procedure"
           open_normally
         fi
-        ${if !luks.reusePassphrases then ''
-          rm -f /crypt-ramfs/passphrase
-        ''}
+        ${optionalString (!luks.reusePassphrases) "rm -f /crypt-ramfs/passphrase"}
     }
     ''}
 
