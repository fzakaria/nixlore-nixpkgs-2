From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyscard: Fix build on Darwin
Date: Mon, 06 Jul 2020 20:04:47 +0000
Message-ID: <91717.rc450451266@nixpkgs.nixlore.dev>
In-Reply-To: <91717.patch.d0c641eaacca@nixpkgs.nixlore.dev>
References: <91717@nixpkgs.nixlore.dev> <91717.patch.d0c641eaacca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91717#discussion_r450451266
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
> @@ -30,6 +30,16 @@ buildPythonPackage rec {
> [...]
> +  # Since Nix reports a constant host version, but proxies to the
> +  # underlying library, it's not possible to determine the correct
> +  # expected error message.  This patch allows both errors to be
> +  # accepted.
> +  # See: https://github.com/LudovicRousseau/pyscard/issues/77
> +  # Building with python from nix on macOS version 10.13 or
> +  # greater still causes this issue to occur.
> +  patches = optionals withApplePCSC [ ./ignore-macos-bug.patch ];

```suggestion
  patches = optionals withApplePCSC [
    (fetchpatch {
      url = "https://github.com/LudovicRousseau/pyscard/commit/945e9c4cd4036155691f6ce9706a84283206f2ef.patch";
      sha256 = "19n8w1wzn85zywr6xf04d8nfg7sgzjyvxp1ccp3rgfr4mcc36plc";
    })
  ];
```
