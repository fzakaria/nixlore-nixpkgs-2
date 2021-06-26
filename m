From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 22:55:28 +0000
Message-ID: <126531.rc659235052@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659165946@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659165946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659235052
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

I tested (again) and it seems to work (requirement: database user has to be named the same as systemd service). So I changed the test to passwordless login.
