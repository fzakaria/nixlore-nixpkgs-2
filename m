From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Thu, 01 Sep 2022 22:53:31 +0000
Message-ID: <129426.rc961161745@nixpkgs.nixlore.dev>
In-Reply-To: <129426.patch.6934a3f8d8d4@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev> <129426.patch.6934a3f8d8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#discussion_r961161745
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,340 @@
> [...]
> +    cache {
> +        use_auto_auth_token = ${toString cfg.cache.useAutoAuthToken}
> +    }
> +    ''}
> +
> +    vault {
> +        address = "${cfg.address}"
> +        ${if (cfg.caCertFile != null) then ''ca_cert = "${cfg.caCertFile}"'' else ''''}

wouldn't `""` be better for the empty string?
