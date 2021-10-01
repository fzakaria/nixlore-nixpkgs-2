From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 01 Oct 2021 11:02:02 +0000
Message-ID: <139174.rc720153149@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r720153149
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,176 @@
> [...]
> +  cfg = config.services.lemmy;
> +  settingsFormat = pkgs.formats.json { };
> +in
> +{
> +  options.services.lemmy = {
> +    enable = mkEnableOption "lemmy server";
> +
> +    useLocalPostgres = mkEnableOption "use local postgres instance";

*IF* (and only if) it fits we have a bit of a pattern in NixOS to create a set of `database` options (yes, even when a `settings` option already contains database configuration. We usually add a `services.foo.database.createLocally` option and infer the details from the rest of the options. Take a look at a few other modules which do this if you're interested in being consistent with other modules in this regard: https://search.nixos.org/options?channel=21.05&from=0&size=50&sort=relevance&type=packages&query=createLocally

My underlying motivation: https://github.com/NixOS/nixpkgs/issues/62073
