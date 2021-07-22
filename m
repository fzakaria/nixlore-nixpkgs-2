From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Thu, 22 Jul 2021 11:06:32 +0000
Message-ID: <126990.rc674699718@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc673849365@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc673849365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r674699718
X-GitHub-Login: arcz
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

@sbellem I've looked into that yesterday and did some experiments and indeed it would be better to build it separately. I've made a simple derivation for `ipp-crypto` parameterized by extra cmake flags for versions with mitigations. The good thing about building from `ipp-crypto` repo is that cmake build is automatically parallelised and runs *a lot* faster. This can be also observed by patching https://github.com/intel/linux-sgx/blob/master/external/ippcp_internal/Makefile#L81 adding `-j$NIX_BUILD_CORES` to `make ippcp_s`. I resigned from using the `ippcp_internal/Makefile` though and replicate it's function inside the sgx-sdk derivation. I didn't finish the whole build yet but I can push my solution so it's clear what I'm talking about.
