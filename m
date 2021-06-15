From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-bridge: init at 1.8-795
Date: Tue, 15 Jun 2021 03:03:06 +0000
Message-ID: <112971.rc651413321@nixpkgs.nixlore.dev>
In-Reply-To: <112971.patch.c8f95fd174a4@nixpkgs.nixlore.dev>
References: <112971@nixpkgs.nixlore.dev> <112971.patch.c8f95fd174a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112971#discussion_r651413321
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/roon-bridge.nix b/nixos/modules/services/audio/roon-bridge.nix
> @@ -0,0 +1,74 @@
> [...]
> +        { from = 9100; to = 9200; }
> +      ];
> +      allowedUDPPorts = [ 9003 ];
> +    };
> +
> +
> +    users.groups.${cfg.group} = {};
> +    users.users.${cfg.user} =

Personally I prefer the pattern where we only provision user and group accounts if `cfg.user` matches the `default` value.

Additionally, if combined with `SupplentaryGroups` would this service work with `DynamicUser`? If the music player intends to manage your music, including the ability to delete, then probably not... but I thought I would ask at least 🤷‍♂️
