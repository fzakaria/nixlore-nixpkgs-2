From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 14:30:05 +0000
Message-ID: <126531.rc659174608@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659165946@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659165946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659174608
X-GitHub-Login: leona-ya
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

No, that wouldn't be nicer. The reason for that is that the module creates a systemd service with a dynamic user. As far as I know postgresql peer authentication is not possible with dynamic users.
