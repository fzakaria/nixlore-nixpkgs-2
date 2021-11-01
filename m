From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spike: move test to installCheck phase
Date: Mon, 01 Nov 2021 19:47:51 +0000
Message-ID: <143832.rc740483976@nixpkgs.nixlore.dev>
In-Reply-To: <143832.rc739650743@nixpkgs.nixlore.dev>
References: <143832@nixpkgs.nixlore.dev> <143832.rc739650743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143832#discussion_r740483976
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
> @@ -28,9 +28,24 @@ stdenv.mkDerivation rec {
> [...]
> +      riscvPkgs = import ../../../.. { crossSystem = lib.systems.examples.riscv64-embedded; };
> +    in
> +    [ which riscvPkgs.riscv-pk riscvPkgs.hello ];
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/spike -m64 $(which pk) $(which hello) | grep -Fq "Hello, world"

That's actually how it was in the NixOS integration test. I can change it back. :)
