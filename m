From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: Wrap register_new_matrix_user
Date: Tue, 08 Feb 2022 21:15:54 +0000
Message-ID: <155473.rc802064718@nixpkgs.nixlore.dev>
In-Reply-To: <155473.patch.2a701e806196@nixpkgs.nixlore.dev>
References: <155473@nixpkgs.nixlore.dev> <155473.patch.2a701e806196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155473#discussion_r802064718
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -119,6 +119,30 @@ ${cfg.extraConfig}
> [...]
> +      listener =
> +        lib.findFirst (
> +          listener: lib.any (
> +            resource: lib.any (
> +              name: name == "client"
> +            ) resource.names
> +          ) listener.resources
> +        ) (lib.last cfg.listeners) cfg.listeners;

How is this supposed to work? If we don't find a matching listener, we just take the last one in the hope that it works?
