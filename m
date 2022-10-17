From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Mon, 17 Oct 2022 06:44:24 +0000
Message-ID: <195371.rc996665007@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc994063546@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc994063546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r996665007
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qtgreet/default.nix b/pkgs/os-specific/linux/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> +{

> Formatting is subjective.

Indeed. I'd like to voice my opinion too never the less. My personal preference is:

```nix
{ stdenv
, lib
, input1
, input2
# ...
, lastInput
}:

stdenv.mkDerivation (finalAttrs: {
})
```

We always start with `{ stdenv` as that's will likely never going to change. However the inputs that come later usually change through out time. With this formatting, adding an input past the last one, will give you a clean diff such as:

```diff
diff --git i/pkgs/applications/misc/syncthingtray/default.nix w/pkgs/applications/misc/syncthingtray/default.nix
index 19561a49291..2b7d39cb3ed 100644
--- i/pkgs/applications/misc/syncthingtray/default.nix
+++ w/pkgs/applications/misc/syncthingtray/default.nix
@@ -18,6 +18,7 @@
 , kioPluginSupport ? true
 , plasmoidSupport  ? true
 , systemdSupport ? true
+, qtgreet
 }:
 
 mkDerivation rec {
```

In comparison to:

```diff
diff --git i/pkgs/applications/misc/syncthingtray/default.nix w/pkgs/applications/misc/syncthingtray/default.nix
index ca2e7d71c86..7d04b948ce0 100644
--- i/pkgs/applications/misc/syncthingtray/default.nix
+++ w/pkgs/applications/misc/syncthingtray/default.nix
@@ -18,7 +18,8 @@
   jsSupport ? true,
   kioPluginSupport ? true,
   plasmoidSupport  ? true,
-  systemdSupport ? true
+  systemdSupport ? true,
+  qtgreet
 }:
 
 mkDerivation rec {
```
