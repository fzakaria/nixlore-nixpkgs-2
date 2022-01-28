From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polkit: Disable pkexec by default
Date: Fri, 28 Jan 2022 10:37:25 +0000
Message-ID: <157120.patch.a8cb94fc5cd1@nixpkgs.nixlore.dev>
In-Reply-To: <157120@nixpkgs.nixlore.dev>
References: <157120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157120/commits/a8cb94fc5cd1a04c6839ea5373e9f6b0a3022922
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2205.section.xml  | 8 ++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md         | 2 ++
 nixos/modules/programs/gamemode.nix                       | 5 ++++-
 nixos/modules/security/polkit.nix                         | 4 +++-
 4 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index c945112ca7a0..fa72f3a07a99 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -228,6 +228,14 @@
           removed due to it being an outdated version.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The polkit module now disables the <literal>pkexec</literal>
+          setuid wrapper by default because it introduces an additional
+          attack surface. It can be re-enabled using
+          <literal>security.polkit.enablePkexec</literal>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The <literal>mailpile</literal> email webclient
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index e9ae1fa7ee7f..a6d3da701ed9 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -78,6 +78,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `services.kubernetes.addons.dashboard` was removed due to it being an outdated version.
 
+- The polkit module now disables the `pkexec` setuid wrapper by default because it introduces an additional attack surface. It can be re-enabled using `security.polkit.enablePkexec`.
+
 - The `mailpile` email webclient (`services.mailpile`) has been removed due to its reliance on python2.
 
 - The MoinMoin wiki engine (`services.moinmoin`) has been removed, because Python 2 is being retired from nixpkgs.
diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
index a377a1619aa0..452ac4a47fab 100644
--- a/nixos/modules/programs/gamemode.nix
+++ b/nixos/modules/programs/gamemode.nix
@@ -53,7 +53,10 @@ in
     };
 
     security = {
-      polkit.enable = true;
+      polkit = {
+        enable = true;
+        enablePkexec = true;
+      };
       wrappers = mkIf cfg.enableRenice {
         gamemoded = {
           owner = "root";
diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index d9c58152f1fa..520d64f8d4b1 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -18,6 +18,8 @@ in
       description = "Whether to enable PolKit.";
     };
 
+    security.polkit.enablePkexec = lib.mkEnableOption "the pkexec setuid binary";
+
     security.polkit.extraConfig = mkOption {
       type = types.lines;
       default = "";
@@ -83,7 +85,7 @@ in
     security.pam.services.polkit-1 = {};
 
     security.wrappers = {
-      pkexec =
+      pkexec = lib.mkIf cfg.enablePkexec
         { setuid = true;
           owner = "root";
           group = "root";
