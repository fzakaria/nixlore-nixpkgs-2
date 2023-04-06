From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages_12.cudatoolkit: hotfix after switching to autoPatchelfHook
Date: Thu, 06 Apr 2023 14:16:27 +0000
Message-ID: <224986.rc1159862462@nixpkgs.nixlore.dev>
In-Reply-To: <224986.patch.b100b0a1cc11@nixpkgs.nixlore.dev>
References: <224986@nixpkgs.nixlore.dev> <224986.patch.b100b0a1cc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986#discussion_r1159862462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -205,6 +221,13 @@ backendStdenv.mkDerivation rec {
>        mv pkg/builds/nsight_systems/target-linux-x64 $out/target-linux-x64
>        mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64
>      ''}
> +      ${lib.optionalString (lib.versionAtLeast version "11.8")
> +      # error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/ivw2ss2ppafxww0f935dvqij5xkgvczz-cudatoolkit-12.0.1/host-linux-x64/Plugins/imageformats/libqtiff.so

```suggestion
      # error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/.......-cudatoolkit-12.0.1/host-linux-x64/Plugins/imageformats/libqtiff.so
```
