From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: change substituteInPlace invocation to an aligning patch
Date: Tue, 29 Nov 2022 19:02:16 +0000
Message-ID: <203642.rc1035169067@nixpkgs.nixlore.dev>
In-Reply-To: <203642.patch.51bf7a7adba9@nixpkgs.nixlore.dev>
References: <203642@nixpkgs.nixlore.dev> <203642.patch.51bf7a7adba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203642#discussion_r1035169067
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,7 +67,28 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
>    pname = pname + lib.optionalString ( !withX && !withNS && !withMacport && !withGTK2 && !withGTK3 ) "-nox";
>    inherit version;
>  
> -  patches = patches fetchpatch;
> +  patches = patches fetchpatch ++
> +            lib.optional nativeComp

please use `lib.optionals`
