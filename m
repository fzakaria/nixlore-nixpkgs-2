From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Mon, 06 Dec 2021 16:58:50 +0000
Message-ID: <148593.rc763194714@nixpkgs.nixlore.dev>
In-Reply-To: <148593.rc763158881@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.rc763158881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r763194714
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -0,0 +1,250 @@
> [...]
> +    assertions = [{
> +      assertion = !(config.boot.specialFileSystems."/dev".options ? "noexec");
> +      message = "SGX requires exec permission for /dev";
> +    }];
> +
> +    users.groups = {
> +      "${cfg.group}" = { };
> +      "sgx_prv" = { };

The `sgx` group is for managing access to the application enclave device, i.e., `/dev/sgx_enclave`. The `sgx_prv` group is for the provisioning device, i.e., `/dev/sgx_provision`. Using the group `sgx` for `sgx_enclave` and the group `sgx_prv` for `sgx_provision` is a convention which we should follow.

Access to the provisioning device implies access to the CPU-unique provisioning certificate key. Therefore, a user which is allowed to create application enclaves _usually_ should not be allowed to create provisioning enclaves. The AESM service is a privileged exception as it provides remote attestation.
