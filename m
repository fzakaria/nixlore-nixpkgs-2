From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: make the test-driver a python package
Date: Thu, 09 Dec 2021 16:25:44 +0000
Message-ID: <149329.rc765953122@nixpkgs.nixlore.dev>
In-Reply-To: <149329.patch.ab693de868e1@nixpkgs.nixlore.dev>
References: <149329@nixpkgs.nixlore.dev> <149329.patch.ab693de868e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149329#discussion_r765953122
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -112,8 +53,13 @@ rec {
> [...]
>      let
> -      # FIXME: get this pkg from the module system
> -      testDriver = pythonTestDriver { inherit qemu_pkg enableOCR;};
> +      # Reifies and correctly wraps the python test driver for
> +      # the respective qemu version and with or without ocr support
> +      testDriver = pkgs.callPackage ./test-driver {
> +        qemu_pkg = qemu_test;
> +        enableOCR = enableOCR;

nitpick:

```suggestion
        inherit enableOCR;
```
