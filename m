From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Wed, 11 Nov 2020 12:05:05 +0000
Message-ID: <103393.rc521311702@nixpkgs.nixlore.dev>
In-Reply-To: <103393.patch.627dfecaddb7@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev> <103393.patch.627dfecaddb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#discussion_r521311702
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    users.groups.${cfg.group} = {};
> +    users.users.${cfg.user} = {
> +      description = "Vector service user";
> +      group = cfg.group;
> +      isSystemUser = true;
> +    };
> +    systemd.services.vector = {

You should consider using the [unit provided by upstream](https://github.com/timberio/vector/blob/0f63b7efa02325d97a18ba5ed548c6ded8004131/distribution/systemd/vector.service) instead.
