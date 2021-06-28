From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Flashback Error while upgrading to 21.05
Date: Mon, 28 Jun 2021 23:54:29 +0000
Message-ID: <128548.c870123138@nixpkgs.nixlore.dev>
In-Reply-To: <128548@nixpkgs.nixlore.dev>
References: <128548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128548#issuecomment-870123138
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this yesterday.  Setting `services.xserver.desktopManager.gnome.flashback.customSessions` in 21.05 causes the build to fail.  I made this patch which got my system up and running: 

```
diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
index 7e578f27cd2..a431b1e33fc 100644
--- a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
+++ b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
@@ -186,8 +186,8 @@ let
       mkSystemdTargetForWm = { wmName }:
         runCommand "gnome-flashback-${wmName}.target" { } ''
           mkdir -p $out/lib/systemd/user
-          cp "${gnome-flashback}/lib/systemd/user/gnome-session-x11@gnome-flashback-metacity.target" \
-            "$out/lib/systemd/user/gnome-session-x11@gnome-flashback-${wmName}.target"
+          cp -r "${gnome-flashback}/lib/systemd/user/gnome-session@gnome-flashback-metacity.target.d" \
+            "$out/lib/systemd/user/gnome-session@gnome-flashback-${wmName}.target.d"
         '';
     };
 

```

Today when I looked into making my patch into a PR, I realized that this change was already made in master by #113957.  Can that PR be backported to 21.05?

@chpatrick @jtojnar
