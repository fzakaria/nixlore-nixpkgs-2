From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 01 Oct 2021 10:51:21 +0000
Message-ID: <139174.rc720147098@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r720147098
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,176 @@
> [...]
> +  options.services.lemmy = {
> +    enable = mkEnableOption "lemmy server";
> +
> +    useLocalPostgres = mkEnableOption "use local postgres instance";
> +    initialisePostgres = mkEnableOption "initialise local postgres instance";
> +    jwtSecretPath = mkOption {
> +      type = types.path;
> +      description = "the path to read the JWT secret";

The description of an option should be proper sentence(s) with capitalization and trailing periods, etc....

`mkEnableOption` takes care of the start of a sentence and a trailing period, so what you have with `mkEnableOption` is correct. Please fixup the rest of the `description` values in your `mkOption` instances where needed.
