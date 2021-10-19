From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 19 Oct 2021 16:39:11 +0000
Message-ID: <124556.rc732054532@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc731936086@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc731936086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r732054532
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
> @@ -0,0 +1,69 @@
> +{ lib, stdenv, runCommand, makeBinaryWrapper }:
> +
> +let
> +  makeGoldenTest = { name, filename }: stdenv.mkDerivation {
> +    name = name;
> +    dontUnpack = true;
> +    buildInputs = [ makeBinaryWrapper ];

Right, running the produced outputs is normally not part of a cross build, because of the `system` mismatch, so what to check here is just that the output executable is of the right type.
You'll need a stdenv which is configured for cross compilation, which can be achieved by reinvoking Nixpkgs or using the `pkgsCross` attribute.
I know the `file` utility can tell you something about which system type an executable is supposed to run on, but there's probably a more direct way to do this.
I'm not much of a cross compilation guru sadly; just someone who's aware of the problems, mostly.
