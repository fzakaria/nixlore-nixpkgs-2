From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Wed, 04 Jan 2023 20:20:47 +0000
Message-ID: <109457.c1371379158@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1371379158
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you convert your test case to a proper VM test? There is a nscd test in nixpkgs, and this stuff usually should work.

Updated draft patch - https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1339020749
Modified the `shadow` test and using this `glibc` patch:
```diff
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 791ac47536f..3e581d2967b 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -149,6 +149,9 @@ callPackage ./common.nix { inherit stdenv; } {
       # Work around a Nix bug: hard links across outputs cause a build failure.
       cp $bin/bin/getconf $bin/bin/getconf_
       mv $bin/bin/getconf_ $bin/bin/getconf
+      # Allow load libnss tcb module.
+      # It is currently not possible to load third party libnss modules from a custom directory.
+      ln -sf /run/current-system/sw/lib/libnss_tcb.so.2 $out/lib/libnss_tcb.so.2
     '';

```
