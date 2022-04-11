From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeAmd, microcodeIntel: fix reproducibility
Date: Mon, 11 Apr 2022 15:03:31 +0000
Message-ID: <165895.rc847430261@nixpkgs.nixlore.dev>
In-Reply-To: <165895.patch.a51fea4403ca@nixpkgs.nixlore.dev>
References: <165895@nixpkgs.nixlore.dev> <165895.patch.a51fea4403ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165895#discussion_r847430261
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/microcode/amd.nix b/pkgs/os-specific/linux/microcode/amd.nix
> @@ -12,13 +12,14 @@ stdenv.mkDerivation {
> [...]
> +    find ${linux-firmware}/lib/firmware/amd-ucode -name \*.bin -print0 | sort -z |\
> +      xargs -0 -I{} sh -c 'cat {} >> kernel/x86/microcode/AuthenticAMD.bin'
>    '';
>  
>    installPhase = ''
>      mkdir -p $out
> -    echo kernel/x86/microcode/AuthenticAMD.bin | bsdcpio -o -H newc -R 0:0 > $out/amd-ucode.img
> +    find kernel -exec touch -h -d '@1' '{}' +

```suggestion
    touch -d @$SOURCE_DATE_EPOCH kernel/x86/microcode/AuthenticAMD.bin
```
