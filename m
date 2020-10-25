From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Sun, 25 Oct 2020 20:01:48 +0000
Message-ID: <101369.c716203442@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-716203442
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Plasma packages won't build with this patch:
>
> ```
> $ nix-build --show-trace -A plasma5.plasma-desktop
> error: while evaluating the attribute 'handled' at /home/erosennin/src/sbox/nixpkgs/pkgs/stdenv/generic/check-meta.nix:256:7:
> while evaluating 'handleEvalIssue' at /home/erosennin/src/sbox/nixpkgs/pkgs/stdenv/generic/check-meta.nix:152:38, called from /home/erosennin/src/sbox/nixpkgs/pkgs/stdenv/generic/check-meta.nix:257:14:
> Package ‘plasma-desktop-5.18.5’ in /home/erosennin/src/sbox/nixpkgs/pkgs/desktops/plasma-5/default.nix:96 is marked as broken, refusing to evaluate.
> ```
I don't know why @ttuegel did this:
```patch
tree c1e91aef7166c593eb8bd0e1017e0c6c531d6676
parent 65b0805f8f38b3d2a6585f4217f026c011cd2cbf
author Thomas Tuegel <thomas.tuegel@runtimeverification.com> Sun Sep 6 13:50:50 2020 -0500
committer Thomas Tuegel <thomas.tuegel@runtimeverification.com> Mon Sep 7 08:06:42 2020 -0500

plasma5: mark broken with Qt >= 5.15


diff --git a/pkgs/desktops/plasma-5/default.nix b/pkgs/desktops/plasma-5/default.nix
index 265c22b5565..8ab4b60156c 100644
--- a/pkgs/desktops/plasma-5/default.nix
+++ b/pkgs/desktops/plasma-5/default.nix
@@ -36,6 +36,7 @@ let
   };
 
   mkDerivation = libsForQt5.callPackage ({ mkDerivation }: mkDerivation) {};
+  qtbase = libsForQt5.callPackage ({ qtbase }: qtbase) {};
 
   packages = self: with self;
     let
@@ -82,6 +83,7 @@ let
             setupHook = args.setupHook or defaultSetupHook;
 
             meta = {
+              broken = lib.versionAtLeast qtbase.version "5.15";
               license = with lib.licenses; [
                 lgpl21Plus lgpl3Plus bsd2 mit gpl2Plus gpl3Plus fdl12
               ];
```
I think it'd be best to revert it in the meantime, and see if users encounter issues. I suspect that due to mixed qt5 versoins used together many applications were broken and as such the false conclusion was reached that the whole set is broken.
