From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Sat, 10 Jul 2021 04:44:49 +0000
Message-ID: <129432.c877565028@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-877565028
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the IPP Crypto library has its own repository, for the SGX SDK, it is built from the source code of the linux-sgx repository. I wrote a derivation for it at https://github.com/NixOS/nixpkgs/pull/126990/files#diff-bcead6f21cf360352863772a4cc6011209461ecba27e7b5f39540f2c64c26f36. 

As mentioned in https://github.com/intel/linux-sgx/issues/719, the header file `sgx_ippcp,h` is missing. I added it in a linux-sgx fork, for the above derivation, as a proof-of-concept. It seems to me that this is something Intel could address.

You probably won't need this, but just in case it can be useful: https://github.com/initc3/sgx-ipp-crypto gives an idea of what is more or less strictly necessary to build IPP Crypto for SGX.
