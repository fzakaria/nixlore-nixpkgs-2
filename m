From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Fri, 23 Jul 2021 00:05:14 +0000
Message-ID: <126990.rc675235932@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc673849365@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc673849365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r675235932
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

> I resigned from using the `ippcp_internal/Makefile` though and replicate it's function inside the sgx-sdk derivation.

So, are you fetching `sgx-asm-pp.py`, and `buildenv.mk` independently, and then replicating the steps of the `ippcp_internal/Makefile` in the derivation?
