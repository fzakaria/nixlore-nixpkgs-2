From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Wed, 06 Oct 2021 07:18:24 +0000
Message-ID: <139174.rc722952218@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r722952218
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.md b/nixos/modules/services/web-apps/lemmy.md
> @@ -0,0 +1,32 @@
> [...]
> +```nix
> +services.lemmy = {
> +  enable = true;
> +  useLocalPostgres = true;
> +  initialisePostgres = true;
> +  settings.hostname = "lemmy.union.rocks";
> +  jwtSecretPath = "/run/secrets/lemmyJwt";
> +  caddy.enable = true;

```suggestion
services.lemmy = {
  enable = true;
  settings = {
    hostname = "lemmy.union.rocks";
    database.createLocally = true;
  };
  jwtSecretPath = "/run/secrets/lemmyJwt";
  caddy.enable = true;
```
