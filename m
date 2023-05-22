From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Mon, 22 May 2023 08:21:12 +0000
Message-ID: <232679.c1556761770@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1556761770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah I just put raitos config in a file and ran `nix repl -I nixos-config=./raito.nix '<nixpkgs/nixos>'`.

To be more specific, and explain this for others, I created the following `raito.nix`:
```nix
{ config, ... }:

{
  config = {
    services.syncthing = {
      enable = true;
      user = "raito";
      group = "users";
      dataDir = "/home/raito/.state/syncthing";
      configDir = "/home/raito/.config/syncthing";
      systemService = false;
    };
  };
}
```
I deleted all `default = ` lines in the `services.syncthing.settings` definitions:
```diff
diff --git i/nixos/modules/services/networking/syncthing.nix w/nixos/modules/services/networking/syncthing.nix
index 7f4338c4b43..0e7c954e561 100644
--- i/nixos/modules/services/networking/syncthing.nix
+++ w/nixos/modules/services/networking/syncthing.nix
@@ -123,7 +123,6 @@ in {
           options = {
             # global options
             options = mkOption {
-              default = {};
               description = mdDoc ''
                 The options element contains all other global configuration options
               '';
@@ -132,7 +131,6 @@ in {
                 options = {
                   localAnnounceEnabled = mkOption {
                     type = types.bool;
-                    default = true;
                     description = lib.mdDoc ''
                       Whether to send announcements to the local LAN, also use such announcements to find other devices.
                     '';
@@ -140,7 +138,6 @@ in {
 
                   localAnnouncePort = mkOption {
                     type = types.int;
-                    default = 21027;
                     description = lib.mdDoc ''
                       The port on which to listen and send IPv4 broadcast announcements to.
                     '';
@@ -148,7 +145,6 @@ in {
 
                   relaysEnabled = mkOption {
                     type = types.bool;
-                    default = true;
                     description = lib.mdDoc ''
                       When true, relays will be connected to and potentially used for device to device connections.
                     '';
@@ -156,17 +152,14 @@ in {
 
                   urAccepted = mkOption {
                     type = types.int;
-                    default = 0;
                     description = lib.mdDoc ''
                       Whether the user has accepted to submit anonymous usage data.
-                      The default, 0, mean the user has not made a choice, and Syncthing will ask at some point in the future.
                       "-1" means no, a number above zero means that that version of usage reporting has been accepted.
                     '';
                   };
 
                   limitBandwidthInLan = mkOption {
                     type = types.bool;
-                    default = false;
                     description = lib.mdDoc ''
                       Whether to apply bandwidth limits to devices in the same broadcast domain as the local device.
                     '';
@@ -174,7 +167,6 @@ in {
 
                   maxFolderConcurrency = mkOption {
                     type = types.int;
-                    default = 0;
                     description = lib.mdDoc ''
                       This option controls how many folders may concurrently be in I/O-intensive operations such as syncing or scanning.
                       The mechanism is described in detail in a [separate chapter](https://docs.syncthing.net/advanced/option-max-concurrency.html).
@@ -186,7 +178,6 @@ in {
 
             # device settings
             devices = mkOption {
-              default = {};
               description = mdDoc ''
                 Peers/devices which Syncthing should communicate with.
 
@@ -206,7 +197,6 @@ in {
 
                   name = mkOption {
                     type = types.str;
-                    default = name;
                     description = lib.mdDoc ''
                       The name of the device.
                     '';
@@ -221,9 +211,7 @@ in {
 
                   autoAcceptFolders = mkOption {
                     type = types.bool;
-                    default = false;
                     description = mdDoc ''
-                      Automatically create or share folders that this device advertises at the default path.
                       See <https://docs.syncthing.net/users/config.html?highlight=autoaccept#config-file-format>.
                     '';
                   };
@@ -234,7 +222,6 @@ in {
 
             # folder settings
             folders = mkOption {
-              default = {};
               description = mdDoc ''
                 Folders which should be shared by Syncthing.
 
@@ -256,7 +243,6 @@ in {
 
                   enable = mkOption {
                     type = types.bool;
-                    default = true;
                     description = lib.mdDoc ''
                       Whether to share this folder.
                       This option is useful when you want to define all folders
@@ -271,7 +257,6 @@ in {
                       check = x: types.str.check x && (substring 0 1 x == "/" || substring 0 2 x == "~/");
                       description = types.str.description + " starting with / or ~/";
                     };
-                    default = name;
                     description = lib.mdDoc ''
                       The path to the folder which should be shared.
                       Only absolute paths (starting with `/`) and paths relative to
@@ -282,7 +267,6 @@ in {
 
                   id = mkOption {
                     type = types.str;
-                    default = name;
                     description = lib.mdDoc ''
                       The ID of the folder. Must be the same on all devices.
                     '';
@@ -290,7 +274,6 @@ in {
 
                   label = mkOption {
                     type = types.str;
-                    default = name;
                     description = lib.mdDoc ''
                       The label of the folder.
                     '';
@@ -298,7 +281,6 @@ in {
 
                   devices = mkOption {
                     type = types.listOf types.str;
-                    default = [];
                     description = mdDoc ''
                       The devices this folder should be shared with. Each device must
                       be defined in the [devices](#opt-services.syncthing.settings.devices) option.
@@ -306,7 +288,6 @@ in {
                   };
 
                   versioning = mkOption {
-                    default = null;
                     description = mdDoc ''
                       How to keep changed/deleted files with Syncthing.
                       There are 4 different types of versioning with different parameters.
@@ -364,7 +345,6 @@ in {
 
                   copyOwnershipFromParent = mkOption {
                     type = types.bool;
-                    default = false;
                     description = mdDoc ''
                       On Unix systems, tries to copy file/folder ownership from the parent directory (the directory it’s located in).
                       Requires running Syncthing as a privileged user, or granting it additional capabilities (e.g. CAP_CHOWN on Linux).
```
And while `NIX_PATH=$PWD`, I ran:
```
env NIXOS_CONFIG=nixpkgs=$PWD/raito.nix nix repl '<nixpkgs>'
```
And in the REPL I typed:
```
nix-repl> :l <nixpkgs/nixos>
Added 6 variables.
```
Which adds the `lib.` functions to the repl's scope. Then I typed:
```
nix-repl> config.services.syncthing.settings
{ devices = «error: error: The option `services.syncthing.settings.devices' is used but not defined.»; folders = «error: error: The option `services.syncthing.settings.folders' is used but not defined.»; options = «error: error: The option `services.syncthing.settings.options' is used but not defined.»; }
```
This seems problematic to me. Do you think @Lassulus this can be solved?

EDIT: Yes, with `lib.converge`:
```
nix-repl> fsettings = lib.filterAttrsRecursive (_: v: v != null && v!={}) config.services.syncthing.settings
nix-repl> fsettings
{ options = { ... }; }
nix-repl> fsettings = lib.converge (lib.filterAttrsRecursive (_: v: v != null && v!={})) config.services.syncthing.settings
nix-repl> fsettings
{ }
```
