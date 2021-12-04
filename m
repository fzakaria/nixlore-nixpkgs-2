From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 11:33:36 +0000
Message-ID: <148535.c986013049@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-986013049
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So i've tried just installing libbpf's linux/btf.h and hope the right one is first in search path -- and was lucky on my local system.
>
> I could indeed build both bcc and pahole with libbpf 0.6.0 and the following patch:
>
> ```
> From 6961308155bf978882aba5705baa9043a7577494 Mon Sep 17 00:00:00 2001
> From: Dominique Martinet <asmadeus@codewreck.org>
> Date: Sat, 4 Dec 2021 20:25:09 +0900
> Subject: [PATCH] libbpf: install linux/btf.h
> 
> This installs the linux/btf.h header in libbpf, which is necessarily
> compatible with bpf/btf.h
> Note that we also ship the linux header's linux/btf.h with glibc, so
> as long as both exist there is no guarantee the right one will be
> used
> 
> diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
> index 8c6b5d0c553c..ba765b4f92e2 100644
> --- a/pkgs/os-specific/linux/libbpf/default.nix
> +++ b/pkgs/os-specific/linux/libbpf/default.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>    makeFlags = [ "PREFIX=$(out)" ];
>  
> +  postInstall = ''
> +    # install linux's libbpf-compatible linux/btf.h
> +    install -Dm444 ../include/uapi/linux/btf.h -t $out/include/linux
> +  '';
> +
>    # FIXME: Multi-output requires some fixes to the way the pkg-config file is
>    # constructed (it gets put in $out instead of $dev for some reason, with
>    # improper paths embedded). Don't enable it for now.
> ```
>
> I don't think we should do it unless we remove it from glibc's though, what do you think?

I think `buildInputs` should have priority over glibc's own header in our cc-wrapper, so we would be safe unless someone adds `glibc` to `buildInputs`.
