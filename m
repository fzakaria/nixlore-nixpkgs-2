From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: change `substituteInPlace` invocation to an aligning patch
Date: Wed, 30 Nov 2022 19:23:22 +0000
Message-ID: <203787.rc1036361348@nixpkgs.nixlore.dev>
In-Reply-To: <203787.patch.8ede52a7c166@nixpkgs.nixlore.dev>
References: <203787@nixpkgs.nixlore.dev> <203787.patch.8ede52a7c166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203787#discussion_r1036361348
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,7 +67,35 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
>    pname = pname + lib.optionalString ( !withX && !withNS && !withMacport && !withGTK2 && !withGTK3 ) "-nox";
>    inherit version;
>  
> -  patches = patches fetchpatch;
> +  patches = patches fetchpatch ++
> +            lib.optionals nativeComp
> +              [

```suggestion
  patches = patches fetchpatch ++ lib.optionals nativeComp [
```
