From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Thu, 23 Sep 2021 14:56:25 +0000
Message-ID: <139174.rc714883169@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r714883169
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

I'm not 100% but we should be able to use the unix socket trick
https://github.com/diesel-rs/diesel/blob/3f3ce57ca1a89274ecf915b70826234c45bd261e/diesel/src/mysql/connection/url.rs#L216
this is how the library handles mysql, but it's probably the same for postgres.
Just leaving this comment so we don't forget to try.
