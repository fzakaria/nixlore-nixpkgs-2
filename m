From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spike: move test to installCheck phase
Date: Sat, 30 Oct 2021 12:44:54 +0000
Message-ID: <143832.rc739650743@nixpkgs.nixlore.dev>
In-Reply-To: <143832.patch.bc71dc23699d@nixpkgs.nixlore.dev>
References: <143832@nixpkgs.nixlore.dev> <143832.patch.bc71dc23699d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143832#discussion_r739650743
X-GitHub-Login: tfc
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

it seems simpler to not depend on `which` by simply writing 

```suggestion
    $out/bin/spike -m64 ${riscvPkgs.riscv-pk}/bin/pk ${riscvPkgs.hello}/bin/hello | grep -Fq "Hello, world"
```

or am i missing something?
