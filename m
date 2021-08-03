From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 03 Aug 2021 23:05:20 +0000
Message-ID: <129432.rc682158115@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r682158115
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,296 @@
> [...]
> +        --replace @SGX_VERSION@ $SGX_VERSION
> +    done
> +  '';
> +
> +  installPhase =
> +    let build = "build/linux";
> +    in
> +    if type == "sdk" then ''

Personally, I'd prefer a common base derivation with two distinct derivations over a flag. In fact, the SDK is a dependency of the PSW package and also in general they have different dependencies.
