From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: Wrap register_new_matrix_user
Date: Tue, 08 Feb 2022 21:17:20 +0000
Message-ID: <155473.rc802065724@nixpkgs.nixlore.dev>
In-Reply-To: <155473.patch.2a701e806196@nixpkgs.nixlore.dev>
References: <155473@nixpkgs.nixlore.dev> <155473.patch.2a701e806196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155473#discussion_r802065724
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -119,6 +119,30 @@ ${cfg.extraConfig}
> [...]
> +          ) listener.resources
> +        ) (lib.last cfg.listeners) cfg.listeners;
> +    in
> +    pkgs.writeShellScriptBin "matrix-synapse-register_new_matrix_user" ''
> +      exec ${cfg.package}/bin/register_new_matrix_user \
> +        $@ \
> +        ${lib.concatMapStringsSep " " (x: "-c ${x}") ([ configFile ] ++ cfg.extraConfigFiles)} \
> +        "${listener.type}://${

Does this really work when `type` is not `http`? As in: *`manhole://127.0.0.1`*?
