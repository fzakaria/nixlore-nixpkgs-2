From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: Wrap register_new_matrix_user
Date: Wed, 19 Jan 2022 20:59:31 +0000
Message-ID: <155473.rc788131590@nixpkgs.nixlore.dev>
In-Reply-To: <155473.patch.2a701e806196@nixpkgs.nixlore.dev>
References: <155473@nixpkgs.nixlore.dev> <155473.patch.2a701e806196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155473#discussion_r788131590
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -119,6 +119,30 @@ ${cfg.extraConfig}
> [...]
> +          listener: lib.any (
> +            resource: lib.any (
> +              name: name == "client"
> +            ) resource.names
> +          ) listener.resources
> +        ) (lib.last cfg.listeners) cfg.listeners;
> +    in
> +    pkgs.writeShellScriptBin "register_new_matrix_user" ''

I like the idea but I'm not sure it's a good idea to use the same name as the original script. This might cause confusion ,depending on the order, if both are in path I think.

Ideally we could use a pre or suffix that reflects the module. `matrix-synapse-register_new_matrix_user`.

But better ideas are welcome.
