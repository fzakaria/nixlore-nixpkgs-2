From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 09:22:33 +0000
Message-ID: <157046.rc794330932@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc794048357@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc794048357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794330932
X-GitHub-Login: kradalby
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

Very happy to take guidance regarding symlinking the file to `/etc`. I tried to clarify why its done in a comment and I have not seen an obvious way to work around it to make the `headscale` CLI "find" it when a user is running it.

Will look into the restartTriggers.
