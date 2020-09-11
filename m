From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: init at 2.2.53.1
Date: Fri, 11 Sep 2020 23:40:49 +0000
Message-ID: <96882.rc487334375@nixpkgs.nixlore.dev>
In-Reply-To: <96882.rc485748078@nixpkgs.nixlore.dev>
References: <96882@nixpkgs.nixlore.dev> <96882.rc485748078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96882#discussion_r487334375
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -0,0 +1,50 @@
> [...]
> +  description = "PrusaSlicer fork with more features and faster development cycle";
> +  override = super: {
> +    inherit version pname;
> +
> +    src = fetchFromGitHub {
> +      owner = "supermerill";
> +      repo = "SuperSlicer";
> +      sha256 = "sha256-CAhwmQ63N/XJYToTnIV84lNnjDGNbkmYPzNKNL/wVxs=";

> @cab404 please, can you run it with `sha256= stdenv.lib.fakeSha256;`?

```
error: --- Error --- nix-daemon
hash mismatch in fixed-output derivation '/nix/store/nrgz6mb2zjk4lhk9qmqj32816qgragpf-source':
  wanted: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
  got:    sha256-CAhwmQ63N/XJYToTnIV84lNnjDGNbkmYPzNKNL/wVxs=
error: --- Error ------------------------------------------------------------ nix-build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/1k3hzlqcgprfg4a095hsbfwjly4scyld-super-slicer-2.2.53.1.drv' failed to build
```
