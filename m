From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma: leave `displayManager.setupCommands` alone
Date: Sun, 05 Feb 2023 23:26:32 +0000
Message-ID: <199881.c1418295637@nixpkgs.nixlore.dev>
In-Reply-To: <199881@nixpkgs.nixlore.dev>
References: <199881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199881#issuecomment-1418295637
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See second edit. Sorry for the noise.

Goose chase enclosed
~~I just started my investigation, but this PR broke Plasma Mobile.~~

~~I'm mentioning it so it is known, and I'm now looking into why, and how to fix.~~

* * *

**EDIT**: I expected that the intent behind this change wasn't the real problem, but that this was broken by some other thing relying on some implicit behaviour here.

With this PR applied, so with the breakage, the only thing required to fix is to ensure `XDG_CONFIG_HOME` is set.
```diff
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index eb0373c686c..63013035220 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -78,6 +78,10 @@ let
     XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-$HOME/.config}
   '';
 
+  startplasma = ''
+    ${set_XDG_CONFIG_HOME}
+  '';
+
 in
 
 {
@@ -402,6 +406,7 @@ in
 
       # Update the start menu for each user that is currently logged in
       system.userActivationScripts.plasmaSetup = activationScript;
+      services.xserver.displayManager.setupCommands = startplasma;
 
       nixpkgs.config.firefox.enablePlasmaBrowserIntegration = true;
     })
```
Will be looking at a more correct fix, but this is interesting. On a hunch I tried an empty `setupCommands` and that doesn't work.

* * *

**EDIT ♯2**: alright, ignore all that, it was masking an error in my config by the presence of `setupCommands`. An undocumented interaction of `setupCommands` with `lightdm`, is that if the script in `display-setup-script=` fails, it [will not attempt to launch](https://github.com/canonical/lightdm/blob/cac805d87fc6d894b06b4f078cf4e3049495f1e6/src/seat.c#L1330-L1336). Each fragments added to `setupCommands` can be ordered in any order, and if a fragment ends-up being the last, and the last command fails, that last command will stop lightdm from working. So the presence of *any* commands that wouldn't fail here was accidentally happening later than my "broken" setup.
