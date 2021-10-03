From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Sun, 03 Oct 2021 05:53:44 +0000
Message-ID: <139174.rc720774372@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r720774372
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,168 @@
> [...]
> +      database.host = "localhost";
> +      database.port = 5432;
> +      database.database = "lemmy";
> +      database.pool_size = 5;
> +
> +      bind = "127.0.0.1";
> +      tls_enabled = true;
> +      pictrs_url = with config.services.pict-rs; "http://${address}:${port}";

```suggestion
      pictrs_url = with config.services.pict-rs; "http://${address}:${toString port}";
```
