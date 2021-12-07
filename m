From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Tue, 07 Dec 2021 00:22:44 +0000
Message-ID: <148593.rc763523914@nixpkgs.nixlore.dev>
In-Reply-To: <148593.rc763158881@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.rc763158881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r763523914
X-GitHub-Login: tomberek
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

What is the right module in which to create the sgx group? I keep bringing this up because the existence or nonexistence of this group caused some problems in systemd startup in stage2 when there were differing bios settings.
