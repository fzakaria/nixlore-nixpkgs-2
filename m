From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Mon, 16 Aug 2021 07:20:14 +0000
Message-ID: <134257.rc689292815@nixpkgs.nixlore.dev>
In-Reply-To: <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689292815
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
> @@ -4,129 +4,194 @@
> [...]
> +    config :pleroma, :media_proxy,
> +      enabled: false,
> +      redirect_on_failure: true
> +
> +    config :pleroma, Pleroma.Repo,
> +      adapter: Ecto.Adapters.Postgres,
> +      username: "pleroma",
> +      password: "SECRET",

Same. This should live in the path pointed by `secretConfigFile`, not in the store.

You can have a loot at the config of the NixOS test to see an example https://github.com/NixOS/nixpkgs/blob/3ab8ce12c2db31268f579c11727d9c63cfee2eee/nixos/tests/pleroma.nix#L123
