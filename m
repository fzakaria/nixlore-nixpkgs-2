From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: make mount have the +s bit.
Date: Sat, 15 Aug 2020 07:50:18 +0000
Message-ID: <95444.c674364318@nixpkgs.nixlore.dev>
In-Reply-To: <95444@nixpkgs.nixlore.dev>
References: <95444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95444#issuecomment-674364318
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow this has been talked over a lot! I still don't understand the security concern against the mere assertion you wanted to suggest in https://github.com/NixOS/nixpkgs/pull/9998 . Do you know how much time I wasted on trying to find this out?

For the protocol, I can't use udisks as I'm not interested in mounting a device. I want to `mount --bind` a local directory.

@edolstra you are the boss. I'd like to save future users at least the time I spent debugging this - If you are against even a mere assertion such as in https://github.com/NixOS/nixpkgs/pull/9998/files :
```nix
          any (fs: [] != intersectLists (splitString "," fs.options)
                                        [ "owner" "user" "users" ])
              fileSystems
          -> all (x: elem x config.security.setuidPrograms)
                 [ "mount" "umount" ];
        message = ''
          The fstab "owner", "user", and "users" options require "mount" and "umount"
          to be setuid.  Please add the following to your system configuration:
              security.setuidPrograms = [ "mount" "umount" ];
        '';
```
How about only mentioning this in the `options` description? Example:
```patch
diff --git i/nixos/modules/tasks/filesystems.nix w/nixos/modules/tasks/filesystems.nix
index 0ade74b957a..796d8e8220f 100644
--- i/nixos/modules/tasks/filesystems.nix
+++ w/nixos/modules/tasks/filesystems.nix
@@ -52,9 +52,16 @@ let
       options = mkOption {
         default = [ "defaults" ];
         example = [ "data=journal" ];
-        description = "Options used to mount the file system.";
-        type = types.listOf nonEmptyStr;
-      };
+        description = ''
+          Options used to mount the file system - the . Note that using either of the
+          options <literal>users</literal>, <literal>user</literal>,
+          <literal>owner</literal> will require you to make `mount` have the +s
+          permission, which is a known security risk. See <link
+          xlink:href="https://www.linuxquestions.org/questions/slackware-14/must-be-superuser-to-use-mount-fstab-is-correct-however-144932/"
+          >this thread</link> and discussion at <link
+          xlink:href="https://github.com/NixOS/nixpkgs/issues/9848">#9848</link>
+        '';
+        type = types.listOf nonEmptyStr; };
 
     };
```
