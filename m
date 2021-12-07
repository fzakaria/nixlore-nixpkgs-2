From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Tue, 07 Dec 2021 10:27:06 +0000
Message-ID: <148593.rc763851842@nixpkgs.nixlore.dev>
In-Reply-To: <148593.rc763158881@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.rc763158881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r763851842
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

~Maybe something like https://github.com/veehaitch/nixpkgs/commit/0666d1b4b3de4696f6d531dc28a90c1ad6f98046?~

See latest commits.
