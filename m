From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 13:06:27 +0000
Message-ID: <126531.rc659165946@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.87619729b918@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.87619729b918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659165946
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vikunja.nix b/nixos/tests/vikunja.nix
> @@ -0,0 +1,66 @@
> [...]
> +          user = "vikunja";
> +          database = "vikunjadb";
> +        };
> +        frontendScheme = "http";
> +        frontendHostname = "localhost";
> +        environmentFiles = [
> +          (pkgs.writeText "vikunja-env" ''
> +            VIKUNJA_DATABASE_PASSWORD=snakeoilpwd

Might be nicer to go passwordless and connect through Unix sockets: https://github.com/jtojnar/nixfiles/blob/28a348c486e749f15be23f59e7cbea8efb08378f/hosts/azazel/ogion.cz/todo/default.nix#L59
