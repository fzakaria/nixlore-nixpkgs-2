From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl534Packages.IOTty doesn't cross-compile
Date: Mon, 18 Oct 2021 19:41:08 +0000
Message-ID: <142122.c946104399@nixpkgs.nixlore.dev>
In-Reply-To: <142122@nixpkgs.nixlore.dev>
References: <142122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142122#issuecomment-946104399
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried if reverting d7caefe891d34de1bc0a8cb0aa8a7ad5e8bfc695 fixed it, but it didn't help - so not sure if it's (only) caused/fixed by a package bump.

I applied (just) that bump manually:

```
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 96203b0be03..00640363302 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11215,10 +11215,10 @@ let
 
   IOTty = buildPerlPackage {
     pname = "IO-Tty";
-    version = "1.15";
+    version = "1.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-Tty-1.15.tar.gz";
-      sha256 = "06mmyr4fkkix1z0j8hnhrccn93isnabf3408kqavn2v2hw7wrya3";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-Tty-1.16.tar.gz";
+      sha256 = "1pcl281fd84hqc5lr48vk66xs223yzkz40zrbmlxr2kkf300j6lg";
     };
     doCheck = !stdenv.isDarwin;  # openpty fails in the sandbox
   };
```

But the package still fails with the same error, dynamic loading not available in this perl:
```
patching ./t/pty_get_winsize.t...
patching ./t/test.t...
Can't load module IO, dynamic loading not available in this perl.
  (You may need to build a new perl executable which either supports
  dynamic loading or has the IO module statically linked into it.)
```
