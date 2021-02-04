From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkinstall: mark as insecure
Date: Thu, 04 Feb 2021 17:37:59 +0000
Message-ID: <111672.c773484089@nixpkgs.nixlore.dev>
In-Reply-To: <111672@nixpkgs.nixlore.dev>
References: <111672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111672#issuecomment-773484089
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The package seems very dead. Maybe we can remove it entirely?
> 
> `releaseTools.debBuild` depends on `checkinstall` and `vmTools` mentions it. I'm not sure what to do about those.
> cc @abbradar @ztzg @aszlig

I am actively using `vmTools`, but am not very familiar with `debBuild`.  There is indeed a relevant comment in the former, but `debBuild` is the root of the dependency DAG—and the only one which is broken by `checkinstall`.

For the record: I tried to reproduce the instructions in this comment: https://github.com/NixOS/nixpkgs/issues/58379#issuecomment-476826482 but it appears that `debBuild` was already pretty broken before the `checkinstall` CVE.

After applying these changes:

 1. Fix for "duplicate formal function argument 'lib'":

    ```diff
    --- a/pkgs/build-support/release/debian-build.nix
    +++ b/pkgs/build-support/release/debian-build.nix
    @@ -4,7 +4,7 @@
     { name ? "debian-build"
     , lib
     , diskImage
    -, src, lib, stdenv, vmTools, checkinstall
    +, src, stdenv, vmTools, checkinstall
     , fsTranslation ? false
     , # Features provided by this package.
       debProvides ? []
    ```

 2. Fix for "cannot coerce a set to a string":

    ```diff
    --- a/pkgs/build-support/release/debian-build.nix
    +++ b/pkgs/build-support/release/debian-build.nix
    @@ -22,7 +22,7 @@ vmTools.runInLinuxImage (stdenv.mkDerivation (
         prePhases = "installExtraDebsPhase sysInfoPhase";
       }
     
    -  // removeAttrs args ["vmTools"] //
    +  // removeAttrs args ["vmTools" "lib"] //
     
       {
         name = name + "-" + diskImage.name + (if src ? version then "-" + src.version else "");
    ```

and adapting the "recipe" with `extraPackages` and `.src`:

```nix
let
  pkgs = import ./. {};
  vm   = pkgs.vmTools.diskImageFuns.debian8x86_64 { extraPackages = [ "ncurses-dev" ]; };
  args = {
    diskImage = vm;
    src  = pkgs.vim.src;
  };
in
pkgs.releaseTools.debBuild args
```

I get a `.deb` which installs (but does not run, due to missing shared libraries) on a `.deb`-based distro.  So: the functionality is salvageable, but definitely not fresh.
