From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix running EFI VM images on aarch64-darwin
Date: Tue, 08 Nov 2022 04:15:25 +0000
Message-ID: <200106.rc1016126672@nixpkgs.nixlore.dev>
In-Reply-To: <200106.patch.30260eac7074@nixpkgs.nixlore.dev>
References: <200106@nixpkgs.nixlore.dev> <200106.patch.30260eac7074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200106#discussion_r1016126672
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -267,6 +271,7 @@ stdenv.mkDerivation rec {
>        (cfg "runstatedir" "/run")
>  
>        (cfg "init_script" (if isDarwin then "none" else "systemd"))
> +      (cfg "qemu_datadir" (if isDarwin then "${qemu}/share/qemu" else ""))

this will pass `-Dqemu_datadir=` on linux so do

```patch
diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index a8f612678d0..1421588523c 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -271,7 +271,6 @@ stdenv.mkDerivation rec {
       (cfg "runstatedir" "/run")
 
       (cfg "init_script" (if isDarwin then "none" else "systemd"))
-      (cfg "qemu_datadir" (if isDarwin then "${qemu}/share/qemu" else ""))
 
       (feat "apparmor" isLinux)
       (feat "attr" isLinux)
@@ -330,6 +329,8 @@ stdenv.mkDerivation rec {
       (storage "scsi" true)
       (storage "vstorage" isLinux)
       (storage "zfs" enableZfs)
+    ] ++ lib.optionals isDarwin [
+      (cfg "qemu_datadir" ("${qemu}/share/qemu"))
     ];
 
   doCheck = true;
```
