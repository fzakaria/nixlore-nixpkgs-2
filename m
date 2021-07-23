From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Fri, 23 Jul 2021 00:00:54 +0000
Message-ID: <126990.rc675234644@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc673849365@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc673849365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r675234644
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +    cd external/ippcp_internal/
> +    make
> +    make clean
> +    make MITIGATION-CVE-2020-0551=LOAD
> +    make clean
> +    make MITIGATION-CVE-2020-0551=CF
> +    cd ../..

Hey @arcz! That sounds good! Are you building from [intel/ipp-crypto](https://github.com/intel/ipp-crypto/tree/ipp-crypto_2020_update3) or from the submodule under [intel/linux-sgx](https://github.com/intel/linux-sgx/tree/master/external/ippcp_internal)? At first I thought that it could perhaps be clearer to build from [intel/ipp-crypto](https://github.com/intel/ipp-crypto/tree/ipp-crypto_2020_update3), but the problem is that building the mitigations (https://github.com/intel/linux-sgx/blob/master/external/ippcp_internal/Makefile#L53-L59), i.e.: 

```makefile
ifeq ($(MITIGATION-CVE-2020-0551), LOAD)
	SUB_DIR = cve_2020_0551_load
	PRE_CONFIG= ASM_NASM="python $(DIR)/../../build-scripts/sgx-asm-pp.py --assembler=nasm --MITIGATION-CVE-2020-0551=LOAD"
else ifeq ($(MITIGATION-CVE-2020-0551), CF)
	SUB_DIR = cve_2020_0551_cf
	PRE_CONFIG= ASM_NASM="python $(DIR)/../../build-scripts/sgx-asm-pp.py --assembler=nasm --MITIGATION-CVE-2020-0551=CF"
endif
```

depends on code that is under the [intel/linux-sgx](https://github.com/intel/linux-sgx) repo, namely [build-scripts/sgx-asm-pp.py](https://github.com/intel/linux-sgx/blob/master/build-scripts/sgx-asm-pp.py).

I initially even extracted what I think is _just_ necessary to build IPP-Crypto for SGX into a standalone repo at https://github.com/initc3/sgx-ipp-crypto, but it does not make sense from a maintenance point of view. So I figured that it's probably best to build IPP-Crypto for SGX from the intel/linux-sgx repo. I plan to talk with Intel about this to see if the build process could somehow be improved.

In any case, I am looking forward to see the approach you've taken.
