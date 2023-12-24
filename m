From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 24 Dec 2023 17:41:11 +0000
Message-ID: <246923.c1868565287@nixpkgs.nixlore.dev>
In-Reply-To: <246923@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#issuecomment-1868565287
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/nixos/tests/man.nix b/nixos/tests/man.nix
index 1ff5af4e8059..7ad583109739 100644
--- a/nixos/tests/man.nix
+++ b/nixos/tests/man.nix
@@ -31,6 +31,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
         };
       }) manImplementations);
     };
+
+    users.users.root.shell = "/bin/sh";
   };
 
   machineSafe = builtins.replaceStrings [ "-" ] [ "_" ];
@@ -76,11 +78,11 @@ in {
   '' + lib.concatMapStrings (machine: ''
     with subtest("Test direct man page lookups in ${machine}"):
       # man works
-      ${machine}.succeed("man man > /dev/null")
+      ${machine}.succeed("su - root -c 'man man > /dev/null'")
       # devman works
-      ${machine}.succeed("man 3 libunwind > /dev/null")
+      ${machine}.succeed("su - root -c 'man 3 libunwind > /dev/null'")
       # NixOS configuration man page is installed
-      ${machine}.succeed("man configuration.nix > /dev/null")
+      ${machine}.succeed("su - root -c 'man configuration.nix > /dev/null'")
 
     with subtest("Test generateCaches via man -k in ${machine}"):
       expected = [
@@ -93,7 +95,7 @@ in {
       ]
 
       for (keyword, page, section) in expected:
-        matches = ${machine}.succeed(f"man -k {keyword}")
+        matches = ${machine}.succeed(f"su - root -c 'man -k {keyword}'")
         if not match_man_k(page, section, matches):
           raise Exception(f"{page}({section}) missing in matches: {matches}")
   '') machineNames;
```

I've succeeded with this patch.
