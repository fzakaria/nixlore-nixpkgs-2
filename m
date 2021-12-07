From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Tue, 07 Dec 2021 09:30:35 +0000
Message-ID: <148593.rc763801727@nixpkgs.nixlore.dev>
In-Reply-To: <148593.rc763158881@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.rc763158881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r763801727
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

Before #148649, we did not create the `sgx` group for the systemd-bundled udev rule you mentioned above. This led to a warning during boot which is now resolved. We currently take care of the `sgx_prv` group in this PR only: create the group (the position you annotated) and the AESM-bundled udev rules assign permissions and create symlinks. 

As an alternative, we could take an approach similar to #148649 and create the `sgx_prv` and the respective udev rule (change group to `sgx_prv`, assign permissions `0660`) independent of having the AESM service enabled or not. I think that would make sense and would leave us with the following permissions:

```shell
# stat -c '%U %G %a %n' /dev/sgx_*
root sgx 660 /dev/sgx_enclave
root sgx_prv 660 /dev/sgx_provision
```

Anyone who should be allowed to create application enclaves joins the `sgx` group. Anyone who should be allowed to create provisioning enclaves (for example the AESM service of this PR) joins the `sgx_prv` group.
