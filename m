From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Sat, 10 Jul 2021 02:23:10 +0000
Message-ID: <129432.c877540901@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-877540901
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @CitadelCore! Thanks for your work! I attempted a pull request (https://github.com/NixOS/nixpkgs/pull/126990) a few weeks ago for the SGX SDK alone. Our works partially overlap, and it probably will not make sense to keep my PR up. 

The main motivation for my approach was reproducibility. Consequently, the IPP Crypto library is built from source, addressing concerns expressed in https://github.com/intel/linux-sgx/issues/363. Also, since recent versions of `binutils` contain the mitigations that Intel includes in their prebuilt binaries, (see https://github.com/intel/linux-sgx/issues/719#issuecomment-863870168), I simply used the recent `binutils` from nixpkgs.

From the point of view of reproducible builds, if the IPP Crypto is not built from source, a verifier will need to use Intel's toolchain to verify the reproducibility of the IPP Crypto, which is very cumbersome. Same reasoning goes for `binutils`.
