From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 11:40:36 +0000
Message-ID: <109561.rc574434869@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574434869
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,207 @@
> [...]
> +          Nix store, by specifying placeholder variables as the option value in Nix and
> +          setting these variables accordingly in the environment file. Currently only used
> +          for the registration secret to allow secure registration when
> +          client_api.registration_disabled is true.
> +
> +          <programlisting>
> +            # snippet of dendrite-related config
> +            services.matrix-dendrite.settings.client_api.registration_shared_secret = $REGISTRATION_SHARED_SECRET

Use quotes and semicolon `"$REGISTRATION_SHARED_SECRET";` so it's a valid Nix expression.
