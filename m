From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Mon, 13 Jun 2022 17:10:13 +0000
Message-ID: <173889.rc895952302@nixpkgs.nixlore.dev>
In-Reply-To: <173889.rc887571303@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.rc887571303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r895952302
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
> @@ -53,7 +53,7 @@
>    dotnetFixupHook = callPackage ({ }:
>      makeSetupHook {
>        name = "dotnet-fixup-hook";
> -      deps = [ dotnet-runtime makeWrapper ];

It isn't, but `makeSetupHook`'s `deps` attribute maps to `propagatedBuildInputs`: https://github.com/NixOS/nixpkgs/blob/2c7a74c9925187476c7cd4f5dd227742b0c9a19a/pkgs/build-support/trivial-builders.nix#L537

That causes the following error:
```console
~/nix/nixpkgs > nix build -Lf . pkgsCross.aarch64-multiplatform.depotdownloader
error: attribute 'runtimeShell' missing

       at /home/ivv/nix/nixpkgs/pkgs/top-level/all-packages.nix:784:17:

          783|       substitutions = {
          784|         shell = targetPackages.runtimeShell;
             |                 ^
          785|         passthru.tests = tests.makeWrapper;
```
`makeWrapper` is also already provided through `buildDotnetModule`'s `nativeBuildInputs`: https://github.com/NixOS/nixpkgs/blob/2c7a74c9925187476c7cd4f5dd227742b0c9a19a/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L99
