From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 28 Feb 2022 20:14:23 +0000
Message-ID: <158605.rc816218014@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815500487@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815500487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r816218014
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +      listener =
> +        lib.findFirst (
> +          listener: lib.any (
> +            resource: lib.any (
> +              name: name == "client"
> +            ) resource.names
> +          ) listener.resources
> +        ) (lib.last cfg.settings.listeners) cfg.settings.listeners;

FIXME added.
