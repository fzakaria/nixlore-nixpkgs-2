From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: split headers to "dev" output
Date: Mon, 17 Apr 2023 19:57:29 +0000
Message-ID: <226609.c1511998299@nixpkgs.nixlore.dev>
In-Reply-To: <226609@nixpkgs.nixlore.dev>
References: <226609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226609#issuecomment-1511998299
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember to check for paths which should we converted to lib.getX
`rg -i "\bpam}"``

```diff
diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
index d5f1820ba75..9fb392365e6 100644
--- a/nixos/modules/programs/rust-motd.nix
+++ b/nixos/modules/programs/rust-motd.nix
@@ -82,7 +82,7 @@ in {
       timerConfig.OnCalendar = cfg.refreshInterval;
     };
     security.pam.services.sshd.text = mkIf cfg.enableMotdInSSHD (mkDefault (mkAfter ''
-      session optional ${pkgs.pam}/lib/security/pam_motd.so motd=/var/lib/rust-motd/motd
+      session optional ${lib.getLib pkgs.pam}/lib/security/pam_motd.so motd=/var/lib/rust-motd/motd
     ''));
     services.openssh.extraConfig = mkIf (cfg.settings ? last_login && cfg.settings.last_login != {}) ''
       PrintLastLog no
diff --git a/pkgs/development/python-modules/python-pam/default.nix b/pkgs/development/python-modules/python-pam/default.nix
index 22dcf9e467b..d88e8ee0099 100644
--- a/pkgs/development/python-modules/python-pam/default.nix
+++ b/pkgs/development/python-modules/python-pam/default.nix
@@ -21,8 +21,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace src/pam/__internals.py \
-      --replace 'find_library("pam")' '"${pam}/lib/libpam.so"' \
-      --replace 'find_library("pam_misc")' '"${pam}/lib/libpam_misc.so"'
+      --replace 'find_library("pam")' '"${lib.getLib pam}/lib/libpam.so"' \
+      --replace 'find_library("pam_misc")' '"${lib.getLib pam}/lib/libpam_misc.so"'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/misc/screensavers/xtrlock-pam/default.nix b/pkgs/misc/screensavers/xtrlock-pam/default.nix
index b87374df14d..244bb88c91b 100644
--- a/pkgs/misc/screensavers/xtrlock-pam/default.nix
+++ b/pkgs/misc/screensavers/xtrlock-pam/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   buildInputs = [ python2 pam xorg.libX11 ];
 
   configurePhase = ''
-    substituteInPlace .config/options.py --replace /usr/include/security/pam_appl.h ${pam}/include/security/pam_appl.h
+    substituteInPlace .config/options.py --replace /usr/include/security/pam_appl.h ${lib.getDev pam}/include/security/pam_appl.h
     substituteInPlace src/xtrlock.c --replace system-local-login xscreensaver
     python configure --prefix=$out
   '';
diff --git a/pkgs/os-specific/linux/gradm/default.nix b/pkgs/os-specific/linux/gradm/default.nix
index cd99dfa5db8..fda17cfb70b 100644
--- a/pkgs/os-specific/linux/gradm/default.nix
+++ b/pkgs/os-specific/linux/gradm/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   preBuild = ''
     substituteInPlace Makefile \
       --replace "/usr/bin/" "" \
-      --replace "/usr/include/security/pam_" "${pam}/include/security/pam_"
+      --replace "/usr/include/security/pam_" "${lib.getDev pam}/include/security/pam_"
 
     substituteInPlace gradm_defs.h \
       --replace "/sbin/grlearn" "$out/bin/grlearn" \
diff --git a/pkgs/servers/http/yaws/default.nix b/pkgs/servers/http/yaws/default.nix
index 7609c6ea545..82c046f9865 100644
--- a/pkgs/servers/http/yaws/default.nix
+++ b/pkgs/servers/http/yaws/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-F1qhq0SEChWw/EBodXKWTqMNmGoTwP2JgkmfANUFD9I=";
   };
 
-  configureFlags = [ "--with-extrainclude=${pam}/include/security" ];
+  configureFlags = [ "--with-extrainclude=${lib.getDev pam}/include/security" ];
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ erlang pam perl ];
diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index f70f2efa071..6afd9668722 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -85,7 +85,7 @@ in buildPythonApplication rec {
     ./fix-122159.patch # https://github.com/NixOS/nixpkgs/issues/122159
   ];
 
-  INCLUDE_DIRS = "${pam}/include";
+  INCLUDE_DIRS = "${lib.getDev pam}/include";
 
   nativeBuildInputs = [
     gobject-introspection
```
