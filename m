From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 05 Apr 2021 19:27:22 +0000
Message-ID: <115339.c813597528@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#issuecomment-813597528
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've backported this to my local copy of the release-20.09 branch and it seems to be working for me, but I've only done some trivial testing.

I've ran into the following errors, though:

1. `/nix/store/xysfjmprg2w4yln2jni2qs81f6gmrk0k-isabelle-2021/Isabelle2021/lib/Tools/getenv: line 81: exec: perl: not found`

I've fixed this error with the following patch:
```diff
diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index 397af8f32eb..258bcb2ccf9 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation rec {
     mv $TMP/$dirname $out
     cd $out/$dirname
     bin/isabelle install $out/bin
+    substituteInPlace lib/Tools/getenv --replace perl ${perl}/bin/perl
   '';
 
   meta = with stdenv.lib; {
```

2. Errors creating directories when first starting `isabelle jedit`:
```
Failed to create directory: "/home/username/.isabelle/Isabelle2021/jedit/DockableWindowManager"
Failed to create directory: "/home/username/.isabelle/Isabelle2021/heaps/polyml-for-isabelle_x86_64-linux/log"
```

I've worked around this by creating the directories manually with `mkdir -p`.

All of these errors were also present in Isabelle 2020, though.
