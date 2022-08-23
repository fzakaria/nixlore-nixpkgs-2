From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: expose EFI prefixes and refactor qemu-vm with it
Date: Tue, 23 Aug 2022 10:14:10 +0000
Message-ID: <187887.rc952423412@nixpkgs.nixlore.dev>
In-Reply-To: <187887.rc951952265@nixpkgs.nixlore.dev>
References: <187887@nixpkgs.nixlore.dev> <187887.rc951952265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187887#discussion_r952423412
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -62,10 +68,21 @@ edk2.mkDerivation projectDscPath {
>  
>    dontPatchELF = true;
>  
> +  passthru =
> +  let
> +    cpuName = stdenv.hostPlatform.parsed.cpu.name;
> +    suffix = suffixes."${cpuName}" or (throw "`${cpuName}` is not supported in this OVMF derivation!");

Done.
