From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Thu, 02 Jul 2020 21:42:25 +0000
Message-ID: <91424.c653232466@nixpkgs.nixlore.dev>
In-Reply-To: <91424@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#issuecomment-653232466
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written in https://github.com/NixOS/nixpkgs/pull/91424#issuecomment-649404506, I think wrapping `restic` to always find `rclone` seems to be less error-prone (and is consistent to what we do with `borg` and `ssh`).

`restic` seems to be pretty coupled with `rclone`. Users should just be able to use `restic`, also to restore from `rclone` remotes, and don't need to worry about also having `rclone` in `$PATH`.

That's how I'd do it:

```diff
diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
index f366533f9bf..e8d7ea3346a 100644
--- a/pkgs/tools/backup/restic/default.nix
+++ b/pkgs/tools/backup/restic/default.nix
@@ -1,4 +1,11 @@
-{ stdenv, lib, buildGoPackage, fetchFromGitHub, installShellFiles, nixosTests}:
+{ stdenv
+, lib
+, buildGoPackage
+, fetchFromGitHub
+, installShellFiles
+, makeWrapper
+, nixosTests
+, rclone }:
 
 buildGoPackage rec {
   pname = "restic";
@@ -15,11 +22,13 @@ buildGoPackage rec {
 
   subPackages = [ "cmd/restic" ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
 
   passthru.tests.restic = nixosTests.restic;
 
-  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+  postInstall = ''
+    wrapProgram $out/bin/restic --prefix PATH : '${rclone}/bin'
+  '' + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
     $out/bin/restic generate \
       --bash-completion restic.bash \
       --zsh-completion restic.zsh \
```

And then of course rclone doesn't need to be in `$PATH` of the systemd unit anymore.
