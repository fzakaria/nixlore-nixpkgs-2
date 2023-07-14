From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell gio system dependency escalation
Date: Fri, 14 Jul 2023 23:29:08 +0000
Message-ID: <243553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243553
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on #240387 I noticed, that I am witnessing an escalation of system dependencies for haskell-gi packages:

e.g. while trying to build `haskellPackages.webkit2gtk3-javascriptcore`:

I witness errors like: 

```
webkit2gtk3-javascriptcore> Error: Setup:
webkit2gtk3-javascriptcore> '/nix/store/yk3w3n1bi8xadabks8flbkri9hk4r6pm-pkg-config-wrapper-0.29.2/bin/pkg-config'
webkit2gtk3-javascriptcore> exited with an error:
webkit2gtk3-javascriptcore> Package libpsl was not found in the pkg-config search path.
webkit2gtk3-javascriptcore> Perhaps you should add the directory containing `libpsl.pc'
webkit2gtk3-javascriptcore> to the PKG_CONFIG_PATH environment variable
webkit2gtk3-javascriptcore> Package 'libpsl', required by 'libsoup-2.4', not found
```

which I can iteratively (this was actually the last one) fix until I have:

```
  webkit2gtk3-javascriptcore = addBuildDepends [
      pkgs.pcre2
      pkgs.pcre
      pkgs.util-linux
      pkgs.libselinux
      pkgs.libsepol
      pkgs.libthai
      pkgs.libdatrie
      pkgs.xorg.libXdmcp
      pkgs.libxkbcommon
      pkgs.libepoxy
      pkgs.xorg.libXtst
      pkgs.libsysprof-capture
      pkgs.sqlite
      pkgs.libpsl
    ] super.webkit2gtk3-javascriptcore;
```
in configuration-nix.nix.

Apparently I need to do similar things for `haskellPackages.gi-soup` and `haskellPackages.gi-javascriptcore` next (for reflex-dom). I also noticed, that this escalation of the number of necessary system dependency overrides had already crept into our overrides, see:

https://github.com/NixOS/nixpkgs/blob/c7ac3583bb94f4c014e2554b4e00fcf42773572c/pkgs/development/haskell-modules/configuration-nix.nix#L321-L339

What is especially unnerving about this is, how it cascades. Does nixpkgs not have any tooling to pull in transitive pkg-config dependencies? (As you can maybe tell I have no clue about this stuff.)

Now my question: Are we doing something wrong? Is this indicative of some bigger issue?
I am fine with stacking more and more overrides on this if this is our only chance, but this feels wrong.

Summoning people who touched this and/or might have some insight: @cdepillabout @sternenseemann @jtojnar @wegank @expipiplus1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243553
