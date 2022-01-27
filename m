From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Thu, 27 Jan 2022 23:31:38 +0000
Message-ID: <157046.rc794086498@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc794048357@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc794048357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794086498
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,486 @@
> [...]
> +        HEADSCALE_OIDC_CLIENT_SECRET="$(head -n1 ${cfg.openIdConnect.clientSecretFile})"
> +        ${cfg.package}/bin/headscale serve
> +      '';
> +
> +      environment = {
> +        # Make sure the systemd configuration reloads if the
> +        # configuration has changed
> +        HEADSCALE_CONFIG_SHA512 = builtins.hashFile "sha512" configFile;

yes, that would work just as well. (we just think it's nicer to not have services use implicit paths in `/etc` if at all possible)
