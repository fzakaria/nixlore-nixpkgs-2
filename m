From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 18:50:21 +0000
Message-ID: <126289.c917689726@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-917689726
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me with release notes.
As a final proposition about the default for owner and group (but current state of the PR is fine by me, feel free to ignore): we can set it to null, and replace null by root except for the combination or (setuid, owner) and (setgid, group). Those must be set explcitely. Possible implementation:
```diff
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 8b1f653d4e2..9c8cd706677 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -871,7 +871,6 @@ in
       unix_chkpwd = {
         setuid = true;
         owner = "root";
-        group = "root";
         source = "${pkgs.pam}/sbin/unix_chkpwd.orig";
       };
     };
diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index f20e36449b0..f9aa55f29fc 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -32,12 +32,14 @@ let
         '';
       };
     options.owner = lib.mkOption
-      { type = lib.types.str;
-        description = "The owner of the wrapper program.";
+      { type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = "The owner of the wrapper program. When null, defaults to root for setgid and setcap wrappers. Required for setuid wrappers.";
       };
     options.group = lib.mkOption
-      { type = lib.types.str;
-        description = "The group of the wrapper program.";
+      { type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = "The group of the wrapper program. When null, defaults to root for setuid and setcap wrappers. Required for setgid wrappers.";
       };
     options.permissions = lib.mkOption
       { type = fileModeType;
@@ -93,13 +95,17 @@ let
     , ...
     }:
     assert (lib.versionAtLeast (lib.getVersion config.boot.kernelPackages.kernel) "4.3");
+    let
+      owner_ = if owner == null then "root" else owner;
+      group_ = if group == null then "root" else group;
+    in
     ''
       cp ${securityWrapper}/bin/security-wrapper "$wrapperDir/${program}"
       echo -n "${source}" > "$wrapperDir/${program}.real"
 
       # Prevent races
       chmod 0000 "$wrapperDir/${program}"
-      chown ${owner}.${group} "$wrapperDir/${program}"
+      chown ${owner_}.${group_} "$wrapperDir/${program}"
 
       # Set desired capabilities on the file plus cap_setpcap so
       # the wrapper program can elevate the capabilities set on
@@ -121,13 +127,17 @@ let
     , permissions
     , ...
     }:
+    let
+      group_ = if group == null && !setgid then "root" else group;
+      owner_ = if owner == null && !setuid then "root" else owner;
+    in
     ''
       cp ${securityWrapper}/bin/security-wrapper "$wrapperDir/${program}"
       echo -n "${source}" > "$wrapperDir/${program}.real"
 
       # Prevent races
       chmod 0000 "$wrapperDir/${program}"
-      chown ${owner}.${group} "$wrapperDir/${program}"
+      chown ${owner_}.${group_} "$wrapperDir/${program}"
 
       chmod "u${if setuid then "+" else "-"}s,g${if setgid then "+" else "-"}s,${permissions}" "$wrapperDir/${program}"
     '';
@@ -185,6 +195,16 @@ in
 
   ###### implementation
   config = {
+    assertions = lib.flatten (lib.mapAttrsToList (name: opts: [
+      {
+        assertion = opts.setuid -> opts.owner != null;
+        message = "${name} is a setuid wrapper so security.wrappers.${name}.owner must be set explicitely.";
+      }
+      {
+        assertion = opts.setgid -> opts.group != null;
+        message = "${name} is a setgid wrapper so security.wrappers.${name}.group must be set explicitely.";
+      }
+    ]) config.security.wrappers);
 
     security.wrappers =
       let
```
