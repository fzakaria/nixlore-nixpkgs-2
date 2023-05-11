From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests: Resolve alias kgx = gnome-console
Date: Thu, 11 May 2023 13:01:46 +0000
Message-ID: <231287.patch.08761de2064a@nixpkgs.nixlore.dev>
In-Reply-To: <231287@nixpkgs.nixlore.dev>
References: <231287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231287/commits/08761de2064afc226cdf43a61b3503b83ac1ef0e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/terminal-emulators.nix                        | 8 ++++----
 .../terminal-emulators/gnome-console/default.nix          | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index 4269d05056d8..dd3ac5718f69 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -51,9 +51,9 @@ let tests = {
 
       kermit.pkg = p: p.kermit-terminal;
 
-      kgx.pkg = p: p.kgx;
-      kgx.cmd = "kgx -e $command";
-      kgx.kill = true;
+      gnome-console.pkg = p: p.gnome-console;
+      gnome-console.cmd = "kgx -e $command";
+      gnome-console.kill = true;
 
       kitty.pkg = p: p.kitty;
       kitty.cmd = "kitty $command";
@@ -118,7 +118,7 @@ in mapAttrs (name: { pkg, executable ? name, cmd ? "SHELL=$command ${executable}
     maintainers = [ jjjollyjim ];
   };
 
-  machine = { pkgsInner, ... }:
+  nodes.machine = { pkgsInner, ... }:
 
   {
     imports = [ ./common/x11.nix ./common/user-account.nix ];
diff --git a/pkgs/applications/terminal-emulators/gnome-console/default.nix b/pkgs/applications/terminal-emulators/gnome-console/default.nix
index 460b6426cdfc..5d3622560f0f 100644
--- a/pkgs/applications/terminal-emulators/gnome-console/default.nix
+++ b/pkgs/applications/terminal-emulators/gnome-console/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     };
   };
 
-  passthru.tests.test = nixosTests.terminal-emulators.kgx;
+  passthru.tests.test = nixosTests.terminal-emulators.gnome-console;
 
   meta = with lib; {
     description = "Simple user-friendly terminal emulator for the GNOME desktop";
