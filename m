From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nano:_add_enable,_package_option,_do_not_?= =?utf-8?q?create_/etc/nanorc_by_=E2=80=A6?=
Date: Sat, 22 Jul 2023 21:11:05 +0000
Message-ID: <244324.rc1271344582@nixpkgs.nixlore.dev>
In-Reply-To: <244324.rc1271340143@nixpkgs.nixlore.dev>
References: <244324@nixpkgs.nixlore.dev> <244324.rc1271340143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244324#discussion_r1271344582
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -32,20 +33,15 @@ in
> [...]
> -          ""
> -      ])
> -      ++ ( lib.optionals (cfg.nanorc != "") [
> -        "# The lines below have been set from value of programs.nano.nanorc"
> -        cfg.nanorc
> -      ])
> -    );
> +    programs.nano.nanorc = lib.mkIf cfg.syntaxHighlight ''

```patch
commit 7f4373ca25970be0438a752389073ef34c23a06a
Author: Artturin <Artturin@artturin.com>
Date:   Sun Jul 23 00:01:08 2023 +0300

    nixos/system-path: enable nano module based on defaultPackages

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index e8bbeac4f720..3a39f06002f1 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -143,7 +143,11 @@ in
 
   config = {
 
-    environment.systemPackages = requiredPackages ++ config.environment.defaultPackages;
+    environment.systemPackages = requiredPackages ++ (lib.remove pkgs.nano config.environment.defaultPackages);
+
+    programs.nano = {
+      enable = mkDefault (builtins.elem pkgs.nano config.environment.defaultPackages);
+    };
 
     environment.pathsToLink =
       [ "/bin"
```
The priority won't be lower than a user added nano, but maybe it'll be ok, there are not many reasons to override nano.
