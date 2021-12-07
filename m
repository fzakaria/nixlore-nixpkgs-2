From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] Save to `/crypt-ramfs/passphrase` always
Date: Tue, 07 Dec 2021 04:25:32 +0000
Message-ID: <149241.patch.9d5ebae270cc@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/9d5ebae270cc8d59ac9bc797a2cc651ea58307e0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After using the pin from `/crypt-ramfs/passphrase`, if
`luks.reusePassphrases` is false, then delete it, otherwise it stays.
---
 nixos/modules/system/boot/luksroot.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index f6830482a8a6..623229478138 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -444,12 +444,7 @@ let
                     # Try reading it from /dev/console with a timeout
                     IFS= read -t 1 -r pin
                     if [ -n "$pin" ]; then
-                       ${if luks.reusePassphrases then ''
-                         # Remember it for the next device
-                         echo -n "$pin" > /crypt-ramfs/passphrase
-                       '' else ''
-                         # Don't save it to ramfs. We are very paranoid
-                       ''}
+                       echo -n "$pin" > /crypt-ramfs/passphrase
                        echo
                        break
                     fi
