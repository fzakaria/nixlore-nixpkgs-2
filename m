From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 10:59:38 +0000
Message-ID: <95854.rc479754782@nixpkgs.nixlore.dev>
In-Reply-To: <95854.patch.a2ed3d9a2b4b@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.patch.a2ed3d9a2b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479754782
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -0,0 +1,155 @@
> [...]
> +            database_type = "sqlite3";
> +            app_service_config_files = [ "/registration.yml" ];
> +
> +            enable_registration = true;
> +
> +            listeners = [
> +              # The default but tls=false
> +              { "bind_address" = ""; "port" = 8448; "resources" = [{ "compress" = true; "names" = [ "client" "webclient" ]; } { "compress" = false; "names" = [ "federation" ]; }]; "tls" = false; "type" = "http"; "x_forwarded" = false; }

Split this up into more lines.
