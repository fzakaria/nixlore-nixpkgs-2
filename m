From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass-embedded: init at 1.62.1
Date: Fri, 28 Apr 2023 23:02:28 +0000
Message-ID: <227286.rc1180870959@nixpkgs.nixlore.dev>
In-Reply-To: <227286.rc1179481396@nixpkgs.nixlore.dev>
References: <227286@nixpkgs.nixlore.dev> <227286.rc1179481396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227286#discussion_r1180870959
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dart-sass-embedded/default.nix b/pkgs/misc/dart-sass-embedded/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "1.62.1";
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
> +
> +  src = let base = "https://github.com/sass/dart-sass-embedded/releases/download/${version}/sass_embedded-${version}"; in

:cry:  I tried to build it from source with:

```nix
{ lib
, stdenvNoCC
, fetchFromGitHub
, buf
, dart
, callPackage
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "dart-sass-embedded";
  version = "1.62.1";

  src = fetchFromGitHub {
    owner = "sass";
    repo = "dart-sass-embedded";
    rev = "refs/tags/${finalAttrs.version}";
    hash = "sha256-GpSus5/QItbzCrOImMvrO6DTAQeODABRNiSYHJlLlIA=";
  };

  nativeBuildInputs = [
    buf
    dart
    (callPackage ../../build-support/dart/fetch-dart-deps {  } {
      buildDrvArgs = finalAttrs;
      vendorHash = "sha256-aEBE+z8M5ivMR9zL7kleBJ8c9T+4PGXoec56iwHVT+c=";
    })
  ];

  buildPhase = ''
    runHook preBuild
    dart run grinder protobuf
    dart run grinder pkg-standalone-dev
    runHook postBuild
  '';

  installPhase = ''
    ls -la
  '';

  meta = with lib; {
    description = "A wrapper for Dart Sass that implements the compiler side of the Embedded Sass protocol";
    homepage = "https://github.com/sass/dart-sass-embedded";
    changelog = "https://github.com/sass/dart-sass-embedded/blob/${version}/CHANGELOG.md";
    license = licenses.mit;
    maintainers = with maintainers; [ shyim ];
  };
})
```

but dart just ended up segfaulting:
```
dart-sass-embedded> unpacking sources
dart-sass-embedded> unpacking source archive /nix/store/1q84s8r7a16mw1l1gwimqb6vrlzicq8p-source
dart-sass-embedded> source root is source
dart-sass-embedded> patching sources
dart-sass-embedded> configuring
dart-sass-embedded> no configure script, doing nothing
dart-sass-embedded> building
error: builder for '/nix/store/b9aiwfh5lfn63bzc47cil6dji562x6z7-dart-sass-embedded-1.62.1.drv' failed due to signal 11 (Segmentation fault);
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/1q84s8r7a16mw1l1gwimqb6vrlzicq8p-source
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       For full logs, run 'nix log /nix/store/b9aiwfh5lfn63bzc47cil6dji562x6z7-dart-sass-embedded-1.62.1.drv'.
```

so I think for now a binary package would be ok.
