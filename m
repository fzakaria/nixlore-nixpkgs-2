From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] emptty: add a description documentation for the "configuration" option
Date: Sun, 02 Apr 2023 15:57:00 +0000
Message-ID: <224378.patch.c92acf1ff5e7@nixpkgs.nixlore.dev>
In-Reply-To: <224378@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378/commits/c92acf1ff5e7f040fa7d7c281899009d8e33556a
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/emptty.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
index 5539894d44d8..7f6b15372ffa 100644
--- a/nixos/modules/services/display-managers/emptty.nix
+++ b/nixos/modules/services/display-managers/emptty.nix
@@ -7,8 +7,6 @@ let
   cfg = config.services.xserver.displayManager.emptty;
 
   defaultConfig = {
-    # note that XORG_ARGS is not included here
-    # config.services.xserver.displayManager.xserverArgs should be used instead
     TTY_NUMBER = 1;
     SWITCH_TTY = true;
     PRINT_ISSUE = true;
@@ -106,6 +104,14 @@ in
 
       configuration = mkOption {
         default = defaultConfig;
+        description = lib.mdDoc ''
+          Configuration options which are passed to emptty as environment
+          variables. Each option is documented in [emptty's README.md](https://github.com/tvrzna/emptty/blob/master/README.md)
+
+          The ``XORG_ARGS`` options is not included here;
+          ``config.services.xserver.displayManager.xserverArgs`` should be used
+          instead.
+        '';
         type = types.submodule {
           options = {
             TTY_NUMBER = mkOption {
