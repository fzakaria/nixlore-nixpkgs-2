From: "Syndamia" <Syndamia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.gedit: Error loading plugin 'externaltools'
Date: Thu, 28 Dec 2023 10:29:39 +0000
Message-ID: <146239.c1871035564@nixpkgs.nixlore.dev>
In-Reply-To: <146239@nixpkgs.nixlore.dev>
References: <146239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146239#issuecomment-1871035564
X-GitHub-Login: Syndamia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/273060 fixes this issue (alongside others like it), though why it still hasn't been merged is beyond me

As a temporary workaround, until this is resolved, you could add an overlay:
If you've never used overlays before, they allow you to override/modify the pkgs attrset.

### How to

Add the following to your `configuration.nix`:
```nix
nixpkgs.overlays = [ (final: prev: {
  gedit = prev.gedit.overrideAttrs (prevAttrs: {
    buildInputs = prevAttrs.buildInputs ++ (with final; [
      gobject-introspection
      python3.pkgs.pygobject3
    ]);

    preFixup = with final; ''
      gappsWrapperArgs+=(
        --prefix PYTHONPATH : "${python3.pkgs.pygobject3}/${python3.sitePackages}:$out/lib/libgedit/plugins/"
      )
    '';
  });
}) ];
```
### Rough explanation

The first error you get normally is:

> ** (gedit:3697734): WARNING **: 12:02:20.332: Error initializing Python Plugin Loader: PyGObject initialization failed
> ImportError: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))

We'll need to add the gobject dependency to gedit, so we update `buildInputs`. However, gedit also needs to know the dependency's location, so we need to update `PYTHONPATH` too, which is done in the `preFixup` step.

Everything was taken from a similar Rhythmbox problem: issue https://github.com/NixOS/nixpkgs/issues/140078 and pr https://github.com/NixOS/nixpkgs/pull/162976

### Beyond gedit

This issue is not really unique to gedit, and this solution is applicable to other packages.

More notably, I first figured it out for xed, though there you need to also create a patch file, since the text editor has trouble finding a library it creates upon building (I think it's because [the `meson` builder is hard-coded to look for libraries under `lib`](https://github.com/NixOS/nixpkgs/blob/2fcb2da9e88f6b7bbee426a5753bd0fd3fda228d/pkgs/by-name/me/meson/setup-hook.sh#L14) but maybe can't handle subdirectories).

Solution for xed [here](https://gitlab.com/Syndamia/nix/-/tree/7391362d84121fc1f464fd36a56c45bac3d8eb98/overlays/xed-editor).
