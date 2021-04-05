From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 05 Apr 2021 21:59:30 +0000
Message-ID: <115339.c813674829@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#issuecomment-813674829
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so the strace didn't reveal much, it was `stat()`ing the `$HOME/.isabelle/Isabelle2021/jedit/DockableWindowManager` directory but it wasn't even trying to create it.

I searched for the place in the source code where the `DockableWindowManager` was being created and noticed it was calling a `make_directory()` function.

There seemed to be 2 `make_directory()` implementations, one in `src/Pure/System/isabelle_system.scala`, which looked fine, and another in `src/Pure/General/ssh.scala`, which was creating the directory via `perl`!

I don't know why on my system, it would call the SSH implementation, but sure enough, the strace revealed `perl` was being searched for in `$PATH` but wasn't being found. I don't know exactly why it was being searched for in `$PATH`, as no `exec*()` call was being executed, AFAICT.

Anyway, on a hunch that the problem was the missing `perl`, I've applied the following patch and it fixed the directory creating errors for me:
```diff
diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index af20cb4b5b2..40d86ee6110 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -93,8 +93,7 @@ stdenv.mkDerivation rec {
     cd $out/$dirname
     bin/isabelle install $out/bin
 
-    substituteInPlace lib/Tools/getenv --replace perl ${perl}/bin/perl
-
+    wrapProgram $out/bin/isabelle --prefix PATH : "${lib.getBin perl}/bin"
     wrapProgram $out/$dirname/src/HOL/Tools/ATP/scripts/remote_atp --set PERL5LIB ${perlPackages.makeFullPerlPath [ perlPackages.LWP ]}
   '';
```

There was still a minor issue that the first time I ran `isabelle jedit` and then exited via the menu, the isabelle process seemed to hang after closing the window, but that only happened the first time -- it seems to be working fine now.
