From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: 1.48.0 -> 1.48.4
Date: Mon, 08 Aug 2022 09:07:02 +0000
Message-ID: <185015.c1207862734@nixpkgs.nixlore.dev>
In-Reply-To: <185015@nixpkgs.nixlore.dev>
References: <185015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185015#issuecomment-1207862734
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I exchanged makeWrapper with makeBinaryWrapper, but it still doesn't seem to work...

```diff
diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index e2da1a30ff1..cbe01427ef9 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , pkg-config
 , autoreconfHook
-, makeWrapper
+, makeBinaryWrapper
 , ncurses
 , cpio
 , gperf
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     flex
     getopt
     gperf
-    makeWrapper
+    makeBinaryWrapper
     pkg-config
     qemu
   ] ++ (with perlPackages; [ perl libintl-perl GetoptLong ModuleBuild ])

```

```console
❯ nix build --print-out-paths .#legacyPackages.x86_64-linux.libguestfs-with-appliance
/nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4

❯ for x in /nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4/bin/*; do y=$(LC_ALL=C "$x" --help 2>&1) || echo "$x: $y" ; done
/nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4/bin/virt-copy-in: No manual entry for .virt-copy-in-wrapped
/nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4/bin/virt-copy-out: No manual entry for .virt-copy-out-wrapped
/nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4/bin/virt-tar-in: No manual entry for .virt-tar-in-wrapped
/nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4/bin/virt-tar-out: No manual entry for .virt-tar-out-wrapped
```

```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4/bin/.virt-copy-in-wrapped' \
    --inherit-argv0 \
    --prefix 'PATH' ':' '/nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4/bin:/nix/store/8pr3v5h8b6qzy49hdwcl2d2pi014h771-hivex-1.3.21/bin:/nix/store/j0zcx96skkssw0bhmfy93dgamqg5bg1w-qemu-7.0.0/bin' \
    --prefix 'PERL5LIB' ':' '/nix/store/ihl7d46wi85jyyd9b0ahlw43qaazslmd-libguestfs-1.48.4/lib/perl5/site_perl'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```

So, if you don't mind I'd leave this issue for another PR.

*EDIT:*

Oh sure, the issue is with scripts in general, so it doesn't help much that the wrapper is a binary. The issue is that the wrapped file itself is a script, right?
