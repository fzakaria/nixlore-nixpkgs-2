From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Sat, 03 Dec 2022 09:11:13 +0000
Message-ID: <203449.rc1038753083@nixpkgs.nixlore.dev>
In-Reply-To: <203449.rc1038705588@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.rc1038705588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1038753083
X-GitHub-Login: veehaitch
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

You think they should use `config.systemd.services.aesmd.environment`? I don't think that's very ergonomic. How should we advice people?
