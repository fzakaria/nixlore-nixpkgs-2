From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 12:55:29 +0000
Message-ID: <95854.rc479766600@nixpkgs.nixlore.dev>
In-Reply-To: <95854.rc479754896@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.rc479754896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479766600
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -0,0 +1,155 @@
> [...]
> +    nodes = {
> +      homeserver = { pkgs, ... }: {
> +        # We'll switch to this once the config is copied into place
> +        specialisation.running.configuration = {
> +          services.matrix-synapse = {
> +            enable = true;
> +            database_type = "sqlite3";
> +            app_service_config_files = [ "/registration.yml" ];

I wonder why synapse should even be allowed to read this location. Maybe the synapse home would be a more appropriate location, and then we think about locking down synapse more in a next step.
