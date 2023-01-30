From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 00:10:33 +0000
Message-ID: <213222.rc1090084105@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.5084ca9d5bce@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.5084ca9d5bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090084105
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir -p $out/bin
> +    cp c_emulator/riscv_sim_${arch} $out/bin
> +    mkdir -p $ocaml_emu/bin
> +    cp ocaml_emulator/riscv_ocaml_sim_${arch} $ocaml_emu/bin
> +    cp -r generated_definitions/coq/ $coq_model
> +    cp -r generated_definitions/isabelle/ $isabelle_model
> +    cp -r generated_definitions/hol4/ $hol4_model
> +    runHook postInstall

Are these files extremely large or something? Keeping everything in $out is fine in most cases.
```suggestion
    runHook preInstall
    
    install -Dm755 c_emulator/riscv_sim_${arch} $out/bin/riscv_sim_${arch}
    install -Dm755 ocaml_emulator/riscv_ocaml_sim_${arch} $ocaml_emu/bin/riscv_ocaml_sim_${arch}
    cp -r generated_definitions/coq/ $coq_model
    cp -r generated_definitions/isabelle/ $isabelle_model
    cp -r generated_definitions/hol4/ $hol4_model
    
    runHook postInstall
```
