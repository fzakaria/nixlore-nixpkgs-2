From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.termonad: Fix dependency on gi-vte
Date: Sat, 25 Jul 2020 06:33:00 +0000
Message-ID: <93798.c663817620@nixpkgs.nixlore.dev>
In-Reply-To: <93798@nixpkgs.nixlore.dev>
References: <93798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93798#issuecomment-663817620
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently building `termonad` failed with errors like the following:
```
Preprocessing library for termonad-4.0.0.0..
Building library for termonad-4.0.0.0..
[ 1 of 14] Compiling Paths_termonad   ( dist/build/autogen/Paths_termonad.hs, dist/build/Paths_termonad.o )
[ 2 of 14] Compiling Termonad.Pcre    ( src/Termonad/Pcre.hs, dist/build/Termonad/Pcre.o )

<no location info>: error:
    <command line>: /nix/store/m698laypml11x54fw35g4cfb7jj2fpsr-gi-gobject-2.0.23/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4/libHSgi-gobject-2.0.23-IQah2rYZEFjLoqlrEACpRH-ghc8.8.4.so: undefined symbol: intern
[ 3 of 14] Compiling Termonad.Prelude ( src/Termonad/Prelude.hs, dist/build/Termonad/Prelude.o )
[ 4 of 14] Compiling Termonad.Gtk     ( src/Termonad/Gtk.hs, dist/build/Termonad/Gtk.o )
[ 5 of 14] Compiling Termonad.Types   ( src/Termonad/Types.hs, dist/build/Termonad/Types.o )
[ 6 of 14] Compiling Termonad.PreferencesFile ( src/Termonad/PreferencesFile.hs, dist/build/Termonad/PreferencesFile.o )
[ 7 of 14] Compiling Termonad.Lenses  ( src/Termonad/Lenses.hs, dist/build/Termonad/Lenses.o )

<no location info>: error:
    <command line>: /nix/store/m698laypml11x54fw35g4cfb7jj2fpsr-gi-gobject-2.0.23/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4/libHSgi-gobject-2.0.23-IQah2rYZEFjLoqlrEACpRH-ghc8.8.4.so: undefined symbol: intern
[11 of 14] Compiling Termonad.Config  ( src/Termonad/Config.hs, dist/build/Termonad/Config.o )
[12 of 14] Compiling Termonad.XML     ( src/Termonad/XML.hs, dist/build/Termonad/XML.o )

<no location info>: error:
    <command line>: /nix/store/m698laypml11x54fw35g4cfb7jj2fpsr-gi-gobject-2.0.23/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4/libHSgi-gobject-2.0.23-IQah2rYZEFjLoqlrEACpRH-ghc8.8.4.so: undefined symbol: intern

builder for '/nix/store/hczcjanw51i1gdfpp0r760w6ddhwi267-termonad-4.0.0.0.drv' failed with exit code 1
error: build of '/nix/store/hczcjanw51i1gdfpp0r760w6ddhwi267-termonad-4.0.0.0.drv' failed
```
This maybe related to https://github.com/haskell-gi/haskell-gi/issues/297.
