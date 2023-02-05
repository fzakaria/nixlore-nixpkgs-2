From: "skyfmmf" <skyfmmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Sun, 05 Feb 2023 17:30:47 +0000
Message-ID: <205220.rc1096750972@nixpkgs.nixlore.dev>
In-Reply-To: <205220.rc1084017672@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev> <205220.rc1084017672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#discussion_r1096750972
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/stgit/default.nix b/pkgs/applications/version-management/stgit/default.nix
> @@ -40,24 +45,20 @@ python3Packages.buildPythonApplication rec {
> [...]
>    ];
> 
> -  buildFlags = [ "all" "doc" ];
> +  buildPhase = [ "make" "all" ] ++ makeFlags;
> 
> -  checkTarget = "test";
> -  checkFlags = [ "PERL_PATH=${perl}/bin/perl" ];
> +  checkPhase = [ "make" "test" ] ++ makeFlags;

I'm not sure how that would work. This now uses `rustPlatform.buildRustPackage` which ignores checkTargets. Instead, it just runs the Rust test then, which are very different than the integration tests behind `make test`.

For a Rust based program that use a Makefiles, the nixpkgs docs write the following: 

> Some packages may use custom scripts for building/installing, e.g. with a Makefile. In these cases, it’s recommended to override the buildPhase/installPhase/checkPhase. 

(from https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo, 17.31.1.6. Custom build/install-procedures)

Using checkTarget that automatically uses the makeFlags sounds cleaner, I'm just now sure how I would use that with Rust.
