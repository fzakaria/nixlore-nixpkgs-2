From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Sat, 03 Dec 2022 04:43:02 +0000
Message-ID: <203449.rc1038705588@nixpkgs.nixlore.dev>
In-Reply-To: <203449.patch.dbff3c22c156@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.patch.dbff3c22c156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1038705588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -25,6 +25,22 @@ in
> [...]
> +      default = { };
> +      description = mdDoc "Additional environment variables to pass to the AESM service.";
> +      # Example environment variable for `sgx-azure-dcap-client` provider library
> +      example = {
> +        AZDCAP_COLLATERAL_VERSION = "v2";
> +        AZDCAP_DEBUG_LOG_LEVEL = "INFO";
> +      };
> +    };

I don't think we need that and should advice people to use the option directly instead.
