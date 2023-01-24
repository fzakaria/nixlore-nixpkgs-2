From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 21:30:57 +0000
Message-ID: <212328.rc1085951989@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085923131@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085923131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085951989
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/depot_tools/default.nix b/pkgs/development/tools/depot_tools/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      linux-ppc64     sha256  79425c0795fb8ba12b39a8856bf7ccb853e85def4317aa6413222f307d4c2dbd
> +      linux-ppc64le   sha256  f9b3d85dde70f1b78cd7a41d2477834c15ac713a59317490a4cdac9f8f092325
> +      linux-riscv64   sha256  bd695164563a66e8d3799e8835f90a398fbae9a4eec24e876c92d5f213943482
> +      linux-s390x     sha256  6f501af80541e733fda23b4208a21ea05919c95d236036a2121e6b6334a2792c
> +      mac-amd64       sha256  41d05580c0014912d6c32619c720646fd136e4557c9c7d7571ecc8c0462733a1
> +      mac-arm64       sha256  dc672bd16d9faf277dd562f1dc00644b10c03c5d838d3cc3d3ea29925d76d931
> +      windows-386     sha256  fa6ed0022a38ffc51ff8a927e3947fe7e59a64b2019dcddca9d3afacf7630444
> +      windows-amd64   sha256  b5423e4b4429837f7fe4d571ce99c068aa0ccb37ddbebc1978a423fd2b0086df

`pkgs/build-support/dotnet/make-nuget-source/default.nix` is the only file inside of the packages section of `nixpkgs` which uses `readFile` on a string like what we're trying to do here. I'm assuming this is 100% expected behavior with Nix as it is probably evaluating the attributes before building.
