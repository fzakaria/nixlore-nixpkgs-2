From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gtk-doc` fails to cross-compile for aarch64 on `nixos-unstable`
Date: Mon, 22 Mar 2021 22:54:56 +0000
Message-ID: <117181.c804448779@nixpkgs.nixlore.dev>
In-Reply-To: <117181@nixpkgs.nixlore.dev>
References: <117181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117181#issuecomment-804448779
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced by adding gtk-doc as buildInput (which was needed, so is correct) here: 884a83cacb69 (https://github.com/NixOS/nixpkgs/pull/114231).

Doing this:
```patch
commit 5e82a07be0b1e14ee62d3d3e6c6648c94b096563
Author: Rick van Schijndel <rol3517@gmail.com>
Date:   Fri Mar 19 11:37:38 2021 +0100

    gtk-doc: fix cross-compilation

diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
index e74a6b9c3c6..b9a70990542 100644
--- a/pkgs/development/tools/documentation/gtk-doc/default.nix
+++ b/pkgs/development/tools/documentation/gtk-doc/default.nix
@@ -32,6 +32,11 @@ python3.pkgs.buildPythonApplication rec {
     passthru.respect_xml_catalog_files_var_patch
   ];
 
+  depsBuildBuild = [
+    python3
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
```
helps, but I'm inclined to believe that's just a bandaid, since I've seen errors down the line when gtk-doc is actually used (not in glib though). So this requires some looking into. Ergo: assume that the above patch is incorrect.

@matthewmazzanti are you sure that removing gtk-doc works? I remember trying (it's a couple of days ago I've looked at this), but it failed for me on searching for gtk-doc.
