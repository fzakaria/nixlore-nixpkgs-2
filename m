From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Tue, 20 Jun 2023 11:52:58 +0000
Message-ID: <181347.rc1235154185@nixpkgs.nixlore.dev>
In-Reply-To: <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r1235154185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -41,43 +48,141 @@ in
> [...]
> -          example = "http://whitelist.trustedservices.intel.com/SGX/LCWL/Linux/sgx_white_list_cert.bin";
> -          description = lib.mdDoc "URL to retrieve authorized Intel SGX enclave signers.";
> +          example = "https://localhost:8081/sgx/certification/v3/";
> +          description = mdDoc "PCCS server address.";
> +        };
> +        options.useSecureCert = mkOption {
> +          type = with types; nullOr bool;
> +          default = null;

What does null mean here? true? From the description this is unclear.
