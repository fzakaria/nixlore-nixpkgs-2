From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Mon, 06 Dec 2021 16:17:58 +0000
Message-ID: <148593.rc763158881@nixpkgs.nixlore.dev>
In-Reply-To: <148593.patch.0b5c9f81e26e@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.patch.0b5c9f81e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r763158881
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

I'm still curious about https://github.com/systemd/systemd-stable/blob/main/rules.d/50-udev-default.rules.in#L43 and if we need the "sgx" group or how "sgx_prv" is different.
