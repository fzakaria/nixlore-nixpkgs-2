From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Thu, 23 Sep 2021 15:06:41 +0000
Message-ID: <139174.rc714893234@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc714883169@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc714883169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r714893234
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +  options.services.lemmy = {
> +    enable = mkEnableOption "Enable lemmy server";
> +
> +    config = mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +        options.database = {
> +          password = mkOption {

From the doc here https://www.postgresql.org/docs/9.4/libpq-connect.html
it should probably be something like
`postgresql:///run/postgresql`
