From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 21 Jul 2021 05:51:20 +0000
Message-ID: <126990.c883910478@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-883910478
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the sgxsdk derivation already builds ippcrypto I think we could have one derivation with two outputs to avoid double work.

Yes, I agree, this makes sense given the current way that IPP Crypto is built for SGX.

Another approach would be to build the IPP Crypto independently, and to use it as a dependency when building the SDK. The advantage of doing so is that building the SDK would be much faster because building the IPP Crypto library takes the most time: ~1h45m e.g.: https://github.com/sbellem/nix-linux-sgx/actions/runs/1051408124.

/cc @arcz
