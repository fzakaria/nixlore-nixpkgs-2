From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add osxkeychainSupport option
Date: Wed, 10 Feb 2021 15:42:20 +0000
Message-ID: <112503.c776801563@nixpkgs.nixlore.dev>
In-Reply-To: <112503@nixpkgs.nixlore.dev>
References: <112503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112503#issuecomment-776801563
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd propose the following changes:
```diff
diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 7779c7f0992..6c3fe5b675b 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -8,7 +8,7 @@
 , svnSupport, subversionClient, perlLibs, smtpPerlLibs
 , perlSupport ? true
 , nlsSupport ? true
-, osxkeychainSupport ? true
+, osxkeychainSupport ? stdenv.isDarwin
 , guiSupport
 , withManual ? true
 , pythonSupport ? true
@@ -20,6 +20,7 @@
 , gzip # needed at runtime by gitweb.cgi
 }:

+assert osxkeychainSupport -> stdenv.isDarwin;
 assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;

@@ -116,7 +117,7 @@ stdenv.mkDerivation {
     make -C contrib/subtree
   '' + (lib.optionalString perlSupport ''
     make -C contrib/diff-highlight
-  '') + (lib.optionalString (stdenv.isDarwin && osxkeychainSupport) ''
+  '') + (lib.optionalString osxkeychainSupport ''
     make -C contrib/credential/osxkeychain
   '') + (lib.optionalString withLibsecret ''
     make -C contrib/credential/libsecret
@@ -130,7 +131,7 @@ stdenv.mkDerivation {

   installFlags = [ "NO_INSTALL_HARDLINKS=1" ];

-  preInstall = (lib.optionalString (stdenv.isDarwin && osxkeychainSupport) ''
+  preInstall = (lib.optionalString osxkeychainSupport ''
     mkdir -p $out/bin
     ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/bin/
     rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
@@ -249,7 +250,7 @@ stdenv.mkDerivation {
          notSupported "$out/$prog"
        done
      '')
-   + lib.optionalString (stdenv.isDarwin && osxkeychainSupport) ''
+   + lib.optionalString osxkeychainSupport ''
     # enable git-credential-osxkeychain on darwin if desired (default)
     mkdir -p $out/etc
     cat > $out/etc/gitconfig << EOF
```
> add a new osxkeychainSupport option to git package in order to be able to disable osxkeychain credential helper if no
wanted / necessary. Keep it true by default such that current logic is not affected.

Sounds good to me, thanks!

> I didn't manage to test it using new osxkeychainSupport as it seems that my --arg osxkeychainSupport false is ignored [...]

Yeah, overriding packages is still not supported that well AFAIK.
You can use e.g. `nix-build -E "with (import <nixpkgs>{}); git.override { osxkeychainSupport = false; }"` to test this.
