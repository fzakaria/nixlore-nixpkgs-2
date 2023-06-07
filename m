From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync does not start
Date: Wed, 07 Jun 2023 18:15:02 +0000
Message-ID: <236365.c1581295158@nixpkgs.nixlore.dev>
In-Reply-To: <236365@nixpkgs.nixlore.dev>
References: <236365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236365#issuecomment-1581295158
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try this patch:

```
$ git diff
diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
index 968770ecd0b..c85fc19f33d 100644
--- a/pkgs/applications/networking/insync/default.nix
+++ b/pkgs/applications/networking/insync/default.nix
@@ -10,6 +10,7 @@
 , libdrm
 , libGL
 , wayland
+, xkeyboard_config
 , libthai
 }:
 
@@ -100,6 +101,8 @@ let
     runScript = writeShellScript "insync-wrapper.sh" ''
     # QT_STYLE_OVERRIDE was used to suppress a QT warning, it should have no actual effect for this binary.
     export QT_STYLE_OVERRIDE=Fusion
+    #
+    export QT_XKB_CONFIG_ROOT="${xkeyboard_config}/share/X11/xkb"
     exec "${insync-pkg.outPath}/lib/insync/insync" "$@"
     '';
```
