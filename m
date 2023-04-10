From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Mon, 10 Apr 2023 20:58:31 +0000
Message-ID: <225051.c1502314548@nixpkgs.nixlore.dev>
In-Reply-To: <225051@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#issuecomment-1502314548
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from adding back the assertions and warnings, this update also provide the following new stuff:

*   Access to the commands this builder use to implement each phase via `finalAttrs.goConfigure`, `finalAttrs.goBuild`, `finalAttrs.goCheck` and `finalAttrs.goInstall`.

*   Document in a comment block how to use the default phases implementation provided by `stdenv.mkDerivation`. Nameely, user can set the corresponding phase to `null`. (It's an existing feature, but not many people know about it.)

*   The warning about `buildFlags` and buildFlagsArray` is now triggered only when `finalAttrs.goBuild` is called (by the user or by the builder). If the user decides to go for the `make`-based build process provided by `stdenv.mkDerivation` or custom `buildPhase`, there's no reason to warn them against the `buildFlags`.


These changes would be useful for quite a few packages including `apptainer`/`singularity`. The current expression looks like

```nix
buildGoModule {
  inherit name version src vendorHash;

  configureScript = "./mconfig";

  configureFlags = [
    "--localstatedir=/var/lib"
    "--runstatedir=/var/run"
  ];

  postConfigure = ''
    # Code borrowed from pkgs/stdenv/generic/setup.sh configurePhase()

    # set to empty if unset
    : ''${configureFlags=}

    # shellcheck disable=SC2086
    $configureScript -V $version "''${prefixKey:---prefix=}$prefix" $configureFlags "''${configureFlagsArray[@]}"

    # End of the code from pkgs/stdenv/generic/setup.sh configurPhase()
  '';

  buildPhase = ''
    runHook preBuild
    make -C builddir -j"$NIX_BUILD_CORES"
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    make -C builddir install LOCALSTATEDIR="$out/var/lib"
    runHook postInstall
  '';

}
```

With this chnge, it would become

```nix
buildGoModule (finalAttrs: {
  inherit name version src vendorHash;

  configureScript = "./mconfig";

  configureFlags = [
    "-V ${finalAttrs.version}"
    "--localstatedir=/var/lib"
    "--runstatedir=/var/run"
  ];

  # Prepare the dependent Go modules with buildGoModule's configurePhase commands
  preConfigure = finalAttrs.goConfigure;

  # Use the default configurePhase provided by stdenv.mkDerivation
  configurePhase = null;

  # It's okay to use buildFlags here as the buildPhase has been overridden
  buildFlags = [
    "-C builddir"
  ];

  # Use the default buildPhase provided by stdenv.mkDerivation
  buildPhase = null;

  installFlags = [
    "-C builddir"
    "LOCALSTATEDIR=${placeholder "out"}/var/lib"
  ];

  # Use the default installPhase provided by stdenv.mkDerivation
  installPhase = null;

})
```
