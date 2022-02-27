From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Sun, 27 Feb 2022 22:25:54 +0000
Message-ID: <158605.rc815500487@nixpkgs.nixlore.dev>
In-Reply-To: <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r815500487
X-GitHub-Login: Ma27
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

Why do we do `lib.last cfg.settings.listeners` here?

(OK, just realized that we do this in the current module as well, but if nobody remembers the reason behind that, we may want to add at least a FIXME here to revisit that at some point)
