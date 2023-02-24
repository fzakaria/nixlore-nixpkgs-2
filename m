From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?cloudcompare_PCL_plugin_doesn=E2=80=99t_work?=
Date: Fri, 24 Feb 2023 01:22:19 +0000
Message-ID: <217948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217948
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I can’t open PCD files in cloudcompare.

The libXt seems to be missing for the PCL plugin to work, as shown in the Console log (it works when I add it to buildinputs).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#cloudcompare --command CloudCompare`
2.  Try to open a PCD file or read error the cloudcompare Console

### Expected behavior

PCD files and the PCL plugin should work in cloudcompare.

### Additional context

Here is the Console log of cloudcompare :
```
[02:10:44] 	libQPCL_IO_PLUGIN.so does not seem to be a valid plugin	(Cannot load library /nix/store/zdsib4kwz3iah6sp23p4q5fzv7v9zvnf-cloudcompare-2.12.4/lib/cloudcompare/plugins/libQPCL_IO_PLUGIN.so: (libXt.so.6: cannot open shared object file: No such file or directory))
[02:10:44] 	libQPCL_PLUGIN.so does not seem to be a valid plugin	(Cannot load library /nix/store/zdsib4kwz3iah6sp23p4q5fzv7v9zvnf-cloudcompare-2.12.4/lib/cloudcompare/plugins/libQPCL_PLUGIN.so: (libXt.so.6: cannot open shared object file: No such file or directory))
```
And the nixpkgs diff that makes it work for me (I have not made a PR because I’m not sure if xorg should be an input)
```diff
diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
index 9b3a22f8b4e..da648fe8814 100644
--- a/pkgs/applications/graphics/cloudcompare/default.nix
+++ b/pkgs/applications/graphics/cloudcompare/default.nix
@@ -18,6 +18,7 @@
 , qttools
 , tbb
 , xercesc
+, xorg
 , wrapGAppsHook
 }:
 
@@ -54,6 +55,7 @@ mkDerivation rec {
     qttools
     tbb
     xercesc
+    xorg.libXt
   ];
 
   cmakeFlags = [
```
### Notify maintainers

@nh2

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 22.11 (Raccoon), 22.11.2620.de5448dab58`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217948
