From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 21:12:50 +0000
Message-ID: <126531.rc659224476@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.87619729b918@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.87619729b918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659224476
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vikunja.nix b/nixos/tests/vikunja.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ''
> +      vikunjaSqlite.wait_for_unit("vikunja-api.service")
> +      vikunjaSqlite.wait_for_open_port(3456)
> +      vikunjaSqlite.succeed("curl --fail http://localhost:3456/api/v1/info")
> +
> +      vikunjaSqlite.wait_for_unit("nginx.service")
> +      vikunjaSqlite.wait_for_open_port(80)
> +      vikunjaSqlite.succeed("curl --fail http://localhost/api/v1/info")

Might want to add another check for the frontend as well to see if it is served correctly, not only if the nginx proxies the api requests correctly.

If we want to go really fancy we could also compare the outputs of `http://localhost:3456/api/v1/info` and `http://localhost/api/v1/info` but I'm not sure if that has any benefit.
