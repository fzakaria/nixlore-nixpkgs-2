From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 24 Dec 2023 17:07:45 +0000
Message-ID: <246923.c1868559929@nixpkgs.nixlore.dev>
In-Reply-To: <246923@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#issuecomment-1868559929
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/nixos/tests/man.nix b/nixos/tests/man.nix
index 1ff5af4e8059..00dede65e47c 100644
--- a/nixos/tests/man.nix
+++ b/nixos/tests/man.nix
@@ -45,6 +45,7 @@ in {
 
   testScript = ''
     import re
+    import os
     start_all()
 
     def match_man_k(page, section, haystack):
@@ -76,6 +77,8 @@ in {
   '' + lib.concatMapStrings (machine: ''
     with subtest("Test direct man page lookups in ${machine}"):
       # man works
+      print("detected PATH: " + os.environ["PATH"])
+      print("detected MANPATH: " + os.environ["MANPATH"])
       ${machine}.succeed("man man > /dev/null")
       # devman works
       ${machine}.succeed("man 3 libunwind > /dev/null")

```

Will fail at 

```
detected PATH: /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/bin:/nix/store/7qv673w08jb40gs7jvqac48bqnfwdfwi-nixos-test-driver-1.1/bin:/nix>
Test "Test direct man page lookups in mandoc" failed with error: "'MANPATH'"
```

So the problem is MANPATH not being set at all. man-db doesn't rely on any environment variables so no problem:

https://github.com/NixOS/nixpkgs/blob/6df37dc6a77654682fe9f071c62b4242b5342e04/nixos/modules/misc/man-db.nix#L61-L84

There's probably something wrong with the test system, or I'm doing something silly.
