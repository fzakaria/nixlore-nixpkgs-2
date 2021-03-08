From: "Hugo Lageneste" <hugo.lageneste@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: sync the crypt-storage
Date: Mon, 08 Mar 2021 20:29:36 +0000
Message-ID: <115451.patch.e09fb63ffc96@nixpkgs.nixlore.dev>
In-Reply-To: <115451@nixpkgs.nixlore.dev>
References: <115451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115451/commits/e09fb63ffc96b5f600c400366ffbb5db562da5c7
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a sync command just after writing to the /crypt-storage file in order to reduce
the possibilities of corruption errors.
---
 nixos/modules/system/boot/luksroot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index fb5269e43d08..f0d3170dc5ac 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -332,6 +332,7 @@ let
 
         if [ $? == 0 ]; then
             echo -ne "$new_salt\n$new_iterations" > /crypt-storage${dev.yubikey.storage.path}
+            sync /crypt-storage${dev.yubikey.storage.path}
         else
             echo "Warning: Could not update LUKS key, current challenge persists!"
         fi
