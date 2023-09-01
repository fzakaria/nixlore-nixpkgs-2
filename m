From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Fri, 01 Sep 2023 22:30:35 +0000
Message-ID: <252244.c1703389820@nixpkgs.nixlore.dev>
In-Reply-To: <252244@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1703389820
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it may be `gnutls`, since it propagates `Security`.  

Proposed patch ( I haven't tested it yet, I'll do it tomorrow )
```diff
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -4,13 +4,19 @@ lib.makeScope pkgs.newScope (self:
   let
     gconf = pkgs.gnome2.GConf;
     inherit (self) callPackage;
+    stdenv = if pkgs.stdenv.isDarwin then pkgs.darwin.apple_sdk_11_0.stdenv else pkgs.stdenv;
     inheritedArgs = {
       inherit gconf;
+      inherit stdenv;
 
       inherit (pkgs.darwin) sigtool;
       inherit (pkgs.darwin.apple_sdk_11_0.frameworks)
         Accelerate AppKit Carbon Cocoa GSS ImageCaptureCore ImageIO IOKit OSAKit
         Quartz QuartzCore UniformTypeIdentifiers WebKit;
+      gnutls =
+        if pkgs.stdenv.isDarwin
+        then pkgs.gnutls.override { inherit stdenv; inherit (pkgs.darwin.apple_sdk_11_0.frameworks) Security; }
+        else pkgs.gnutls;
     };
   in {
```
