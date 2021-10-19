From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 19 Oct 2021 14:35:15 +0000
Message-ID: <124556.rc731936086@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.b7e00ed89ecf@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.b7e00ed89ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r731936086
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

```suggestion
    strictDeps = true;
    buildInputs = [ makeBinaryWrapper ];
```

This will make stdenv behave more closely to cross compilation. I always get confused by the interaction between setup hooks and `buildInputs`/`nativeBuildInputs` and input propagation, so maybe this should be `nativeBuildInputs`? idk
