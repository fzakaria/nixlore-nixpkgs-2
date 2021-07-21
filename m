From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 21 Jul 2021 22:04:23 +0000
Message-ID: <126990.rc674376166@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc673849365@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc673849365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r674376166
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

Good question. I guess there's a much better and cleaner way to this. The above builds the IPP Crypto library multiple times, and therefore `make clean` must be invoke in-between each build. Each build addresses a different mitigation or no mitigation at all.

I will look into a better approach to this. If you have suggestions please let me know.

As suggested by @arcz, it may perhaps be best to modify the derivation such that it has multiple outputs. See also related https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-883910478.
