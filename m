From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Thu, 14 Oct 2021 09:21:26 +0000
Message-ID: <129432.rc728797280@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r728797280
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sgx.nix b/nixos/modules/security/sgx.nix
> @@ -0,0 +1,167 @@
> [...]
> +        default = pkgs.intel-sgx-sdk;
> +        defaultText = "pkgs.intel-sgx-sdk";
> +        description = "The SGX SDK (software development kit) package to use.";
> +      };
> +
> +      driver = mkOption {
> +        type = types.package;
> +        default = pkgs.linuxPackages.isgx;

This needs to be `config.boot.kernelPackages.isgx`. Otherwise, it will mix up kernel modules and kernel with different versions.

As a side note: Newer kernels come with SGX support built-in, but I'm not sure whether this is a realistic option just yet.
