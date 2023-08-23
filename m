From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa-mem2: init at version 2.2.1
Date: Wed, 23 Aug 2023 05:27:19 +0000
Message-ID: <248172.rc1302498043@nixpkgs.nixlore.dev>
In-Reply-To: <248172.patch.556dac072591@nixpkgs.nixlore.dev>
References: <248172@nixpkgs.nixlore.dev> <248172.patch.556dac072591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248172#discussion_r1302498043
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/include/safe_mem_lib.h
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/safeclib/memset16_s.c
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/safeclib/memset32_s.c
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/safeclib/memset_s.c
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/safeclib/wmemset_s.c
> +  '';
> +

```suggestion

  buildFlags = [
    (if stdenv.hostPlatform.sse4_2Support then "arch=sse42"
    else if stdenv.hostPlatform.avxSupport then "arch=avx"
    else if stdenv.hostPlatform.avx2Support then "arch=avx2"
    else if stdenv.hostPlatform.avx512Support then "arch=avx512"
    else "arch=sse41")
  ];
```
Some binaries are generated depending on the optimization level, but we only need one. 
Using the build flag, we get the appropriate optimization.
ref) https://github.com/bwa-mem2/bwa-mem2/blob/cf4306a47dac35e7e79a9e75398a35f33900cfd0/Makefile#L54
