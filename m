From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 23:22:24 +0000
Message-ID: <126531.rc659237073@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659224476@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659224476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659237073
X-GitHub-Login: leona-ya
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

I added a check for the frontend part. The other one I would save for the future
