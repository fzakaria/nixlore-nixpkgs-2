From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimpPlugins.resynthesizer: requires python2
Date: Fri, 17 Mar 2023 13:46:22 +0000
Message-ID: <221599.c1473869533@nixpkgs.nixlore.dev>
In-Reply-To: <221599@nixpkgs.nixlore.dev>
References: <221599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221599#issuecomment-1473869533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`resynthesizer` is created using `pluginDerivation`:

https://github.com/NixOS/nixpkgs/blob/1d07677d2a3f61ca85ae4524732af5f7636e8dff/pkgs/applications/graphics/gimp/plugins/default.nix#L190

If you do

```nix
gimpPlugins.resynthesizer.overrideAttrs (
  oldAttrs: {
    gimp = ...;
  };
}
```

you will just add a new `gimp` attribute to the attribute set passed to `stdenv.mkDerivation` by `mkDerivation`. But that will not be used by anything since nothing expects that attribute.

Moreover, overlay like

```nix
packageOverrides = pkgs: with pkgs; {
    gimpPlugins.resynthesizer = ...;
};
```

is identical to

```nix
packageOverrides = pkgs: with pkgs; {
  gimpPlugins = {
    resynthesizer = ...;
  };
};
```

And since overlays do not perform recursive merge, there is no `gimpPlugins.gimp` attribute and the GIMP wrapper expression crashes.

`gimpPlugins` is actually a scope

https://github.com/NixOS/nixpkgs/blob/1d07677d2a3f61ca85ae4524732af5f7636e8dff/pkgs/applications/graphics/gimp/plugins/default.nix#L11

so the proper way to override `gimp` used by `gimpPlugins` through `gimpPlugins.overrideScope'`:

```nix
pkgs:
{
  gimpPlugins = pkgs.gimpPlugins.overrideScope' (gimpPluginsFinal: gimpPluginsPrev: {
    gimp = gimpPluginsPrev.gimp.override {
      withPython = true;
    };
  });
}
```

But you will still need to override the top-level GIMP, since that is what will actually use control interpreters, so I would just go with the first package set override you came up with

```nix
pkgs:
{
  gimp = pkgs.gimp.override {
    withPython = true;
  };
}
```

There are ways we could make the wrapper automatically enable Python 2 when a plug-in depending on it is selected but IMO the additional complexity is not worth it. Especially, when we would need to disable Python 2 specific plug-ins.

https://github.com/NixOS/nixpkgs/blob/1d07677d2a3f61ca85ae4524732af5f7636e8dff/pkgs/applications/graphics/gimp/wrapper.nix
