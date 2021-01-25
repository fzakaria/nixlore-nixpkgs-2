From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rr fails to build in unstable
Date: Mon, 25 Jan 2021 14:23:06 +0000
Message-ID: <110756.c766849773@nixpkgs.nixlore.dev>
In-Reply-To: <110756@nixpkgs.nixlore.dev>
References: <110756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110756#issuecomment-766849773
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, for now this?
```diff
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12583 +12583,3 @@ in
-  rr = callPackage ../development/tools/analysis/rr { };
+  rr = callPackage ../development/tools/analysis/rr {
+    stdenv = gcc9Stdenv; # hidden symbol `rr_syscall_addr' isn't defined
+  };
```

and also clean up the unstable variant not to override other parameters from plain `rr`
```diff
--- a/pkgs/development/tools/analysis/rr/unstable.nix
+++ b/pkgs/development/tools/analysis/rr/unstable.nix
@@ -8,6 +8 @@
-{ callPackage, fetchFromGitHub }:
-
-let
-  rr = callPackage ./. {};
-in
-
+{ rr, fetchFromGitHub }:
```
