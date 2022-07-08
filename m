From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Fri, 08 Jul 2022 15:55:10 +0000
Message-ID: <180348.rc916948851@nixpkgs.nixlore.dev>
In-Reply-To: <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev> <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#discussion_r916948851
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # We are NOT in $sourceRoot here
> +  postUnpack = ''
> +    mkdir -p $sourceRoot/lib/qtil
> +    cp -r qtil/* $sourceRoot/lib/qtil/
> +  '';
> +
> +  configurePhase = "qmake PREFIX=$out";

On overriding in general:

When you overload a `*Phase` you usually also need to carry `pre*` and `post*` hooks for a phase to allow users plug in local amendments:

```
  configurePhase = ''
   runHook preConfigure
   qmake PREFIX=$out
  runHook postConfigure
  '';
```

Or alternatively you could use `postConfigure` ato add your change on top of existing `configurePhase`.

On overriding in this case:

Why default does not work for you? Looking at the build log for derivation without `configurePhase` it seems to pass at least expected `PREFIX`:

```
ocs-url> configuring
ocs-url> QMAKEPATH=/nix/store/8rdai5xk0cj9zycbhybrk80y6wxxjn35-qtbase-5.15.3-dev:/nix/store/njawgmqbyazg9zm2ciwcnxxfnd2zv0ca-qtsvg-5.15.3-dev:/nix/store/xl56l0czgxpsr8xa99h05lpppv9qgzl5-qtdeclarative-5.15.3-dev
ocs-url> qmake PREFIX=/nix/store/2b41jn5ldbrp4ish3lgpp5x5f8chs3bv-ocs-url NIX_OUTPUT_OUT=/nix/store/2b41jn5ldbrp4ish3lgpp5x5f8chs3bv-ocs-url NIX_OUTPUT_DEV=/nix/store/2b41jn5ldbrp4ish3lgpp5x5f8chs3bv-ocs-url NIX_OUTPUT_BIN=/nix/store/2b41jn5ldbrp4ish3lgpp5x5f8chs3bv-ocs-url NIX_OUTPUT_DOC=/nix/store/2b41jn5ldbrp4ish3lgpp5x5f8chs3bv-ocs-url/share/doc/qt-5.15.3 NIX_OUTPUT_QML=/nix/store/2b41jn5ldbrp4ish3lgpp5x5f8chs3bv-ocs-url/lib/qt-5.15.3/qml NIX_OUTPUT_PLUGIN=/nix/store/2b41jn5ldbrp4ish3lgpp5x5f8chs3bv-ocs-url/lib/qt-5.15.3/plugins CONFIG+=release
```
