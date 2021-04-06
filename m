From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Tue, 06 Apr 2021 21:20:48 +0000
Message-ID: <118461.c814447501@nixpkgs.nixlore.dev>
In-Reply-To: <118461@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#issuecomment-814447501
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got nerd-sniped by this as well.

I'm not familiar with scons or the issues here, but I guess it intentionally tries to prevent the environment from affecting the build in an uncontrolled way. So, I decided I'd just try patching the envs that it uses:
```diff
diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index 55035add919..de3a0f5ef11 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -32,12 +32,9 @@ stdenv.mkDerivation rec {
     sha256 = "15xfkcw1bkfyf3z8kl23k3rlv702m0h7ghqxvhniynvlwbgh6j2x";
   };
 
-  CFLAGS="-I${lib.getDev util-linux}/include";
-
   nativeBuildInputs = [
     pkg-config
     sphinx
-    gettext
     scons
   ] ++ lib.optionals withGui [
     makeWrapper
@@ -59,11 +56,24 @@ stdenv.mkDerivation rec {
     python3.pkgs.pygobject3
   ];
 
-  # this doesn't seem to support configureFlags, and appends $out afterwards,
-  # so add the --without-gui in front of it
-  prefixKey = lib.optionalString (!withGui) " --without-gui "
-    + lib.optionalString stdenv.isDarwin " --without-gettext "
-    + "--prefix=";
+  prePatch = ''
+    substituteInPlace SConstruct \
+      --replace "'CFLAGS'" "'NIX_CFLAGS_COMPILE'" \
+      --replace "'LDFLAGS'" "'NIX_LDFLAGS'"
+
+    # remove sources of nondeterminism
+    substituteInPlace lib/cmdline.c \
+      --replace "__DATE__" "\"Jan  1 1970\"" \
+      --replace "__TIME__" "\"00:00:00\""
+    substituteInPlace docs/SConscript \
+      --replace "gzip -c " "gzip -cn "
+  '';
+
+  prefixKey = "--prefix=";
+
+  sconsFlags = lib.optionals (!withGui) [
+    "--without-gui"
+  ];
 
   # in GUI mode, this shells out to itself, and tries to import python modules
   postInstall = lib.optionalString withGui ''
```
I won't swear that this is the right way, or that some of my specific changes didn't also break nixos/linux, but with the above I do have it passing `nix-build --check`, and the translations appear to be working:
```console
$ result/bin/rmlint --version
version 2.10.1 compiled: Jan  1 1970 at [00:00:00] "Ludicrous Lemur" (rev unknown)
compiled with: -mounts +nonstripped -fiemap +sha512 +bigfiles +intl +replay +xattr -btrfs-support

rmlint was written by Christopher <sahib> Pahl and Daniel <SeeSpotRun> Thomas.
The code at https://github.com/sahib/rmlint is licensed under the terms of the GPLv3.

$ LANG="fr_FR.UTF-8" result/bin/rmlint --version
version 2.10.1 compiled: Jan  1 1970 at [00:00:00] "Ludicrous Lemur" (rev unknown)
compilé par: -mounts +nonstripped -fiemap +sha512 +bigfiles +intl +replay +xattr -btrfs-support

rmlint est codé par Christopher <sahib> Pahl et Daniel <SeeSpotRun> Thomas.
Le code disponible via https://github.com/sahib/rmlint est publié sous les termes de la licenceGPLv3.
```
