From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Fri, 03 Feb 2023 01:32:20 +0000
Message-ID: <213832.rc1095257535@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.6f2d5c582b48@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.6f2d5c582b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1095257535
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp c_emulator/riscv_sim_${arch} $out/bin
> +    mkdir $out/share/
> +    cp -r generated_definitions/{coq,hol4,isabelle} $out/share/
> +    runHook postInstall
> +  '';

Keep an empty line between the boilerplate codes and your own.
```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp c_emulator/riscv_sim_${arch} $out/bin
    mkdir $out/share/
    cp -r generated_definitions/{coq,hol4,isabelle} $out/share/

    runHook postInstall
  '';
```
