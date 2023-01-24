From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 10:35:01 +0000
Message-ID: <212328.rc1085093252@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085093252
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      "src/third_party/dart/tools/sdks/dart-sdk/bin/dart2js"
> +      "src/flutter/tools/gn"
> +    ];
> +
> +    ## FIXME: instead of patching a bunch of binaries, maybe we copy from nixpkgs?
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r -P --no-preserve=mode,ownership $buildroot $out/src

remove binaryFixes
instead of "chmod 0755", remove `--no-preserve=mode,ownership`, add `chmod -R +w`
instead of patchelf, add `autoPatchelfHook` to nativeBuildInputs 

remove shellFixes
fixupPhase should run patchShebangs on $out, which should fix all executable script files
