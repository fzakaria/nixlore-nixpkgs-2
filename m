From: "Stella" <keksbg@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use `readlink -m` instead of `readlink -f`
Date: Fri, 15 Jul 2022 22:38:26 +0000
Message-ID: <181652.patch.56327f94c911@nixpkgs.nixlore.dev>
In-Reply-To: <181652@nixpkgs.nixlore.dev>
References: <181652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181652/commits/56327f94c911f54580506de24f4e59651eff0820
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change will let certain invalid paths to be passed, avoiding extremely weird and hard to debug behavior. See https://github.com/containers/bubblewrap/issues/520 for what I personally encountered.
```
~
❯ readlink -f stupid

~
❯ readlink -m stupid
/home/keksbg/haha/nonexistent

~
❯ file stupid
stupid: broken symbolic link to haha/nonexistent

~
❯ ls -l
total 2004
drwxr-xr-x 1 keksbg users     74 Jul  7 21:10 Desktop
drwxr-xr-x 1 keksbg users   1622 Jul 15 14:10 Downloads
lrwxrwxrwx 1 keksbg users     68 Jul 15 22:56 Games -> /nix/store/8diigfki448nn52sdpnmkdphm62pfhw3-home-manager-files/Games
lrwxrwxrwx 1 keksbg users     71 Jul 15 22:56 Projects -> /nix/store/8diigfki448nn52sdpnmkdphm62pfhw3-home-manager-files/Projects
drwxr-xr-x 1 keksbg users    736 Jul 15 23:29 bubblewrap
drwxr-xr-x 1 keksbg users    144 Jul 15 23:28 flake
drwxr-xr-x 1 keksbg users      0 Jul  7 23:06 mnt
-rw-r--r-- 1 keksbg users  41013 Jul  7 20:17 Passwords.kdbx
-rw-r--r-- 1 keksbg users   2091 Jul  7 19:59 backup_2022-07-07.sec.pgp
-rw-r--r-- 1 keksbg users  72124 Jul 15 21:13 bwrap.log
-rw------- 1 keksbg users  43329 Jul 15 21:39 callgrind.out.67088
-rw-r--r-- 1 keksbg users 922539 Jul 15 17:46 lutris.log
lrwxrwxrwx 1 keksbg users      6 Jul 16 01:21 notstupid -> stupid
-rw-r--r-- 1 keksbg users 923942 Jul 15 20:02 steam-run.log
-r-xr-xr-x 1 keksbg users   6473 Jul 15 23:46 steam-run.sh
lrwxrwxrwx 1 keksbg users     16 Jul 16 01:22 stupid -> haha/nonexistent
-rwxr-xr-x 1 keksbg users   6538 Jul 15 21:26 test.sh
```
`bwrap` handles nonexistent mounts/symlinks/such just fine.
---
 pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index e44519a04046..1a35503238ab 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -71,7 +71,7 @@ let
       "pki"
     ];
   in concatStringsSep "\n  "
-  (map (file: "--ro-bind-try $(${coreutils}/bin/readlink -f /etc/${file}) /etc/${file}") files);
+  (map (file: "--ro-bind-try $(${coreutils}/bin/readlink -m /etc/${file}) /etc/${file}") files);
 
   # Create this on the fly instead of linking from /nix
   # The container might have to modify it and re-run ldconfig if there are
