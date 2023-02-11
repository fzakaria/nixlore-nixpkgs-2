From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Sat, 11 Feb 2023 20:49:03 +0000
Message-ID: <214011.rc1103695754@nixpkgs.nixlore.dev>
In-Reply-To: <214011.rc1103645208@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev> <214011.rc1103645208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#discussion_r1103695754
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -33,19 +36,36 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  nativeBuildInputs =
> +    lib.optional pythonSupport [ swig ];
> +
>    buildInputs = [ openssl libsamplerate ]
> +    ++ lib.optional pythonSupport python3

Aah cool, yes, python as nativeBuildInput makes sense. Adding it to `nativeBuildInputs` did work partly, but `${python.interpreter}` still referred to the non-native python binary, which failed the build. I reverted `${python.interpreter}` to `python` again, that (combined with python in nativeBuildInputs`) did work to run: `nix build .#pkgsCross.aarch64-multiplatform.pjsip`

I understand the output of nixpkgs-review a bit better now as well, that resulted in:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- jami-client-qt
- ring-daemon

  5 packages built:

- jami-client
- jami-daemon
- pjsip
- python310Packages.pjsua2
- python311Packages.pjsua2
