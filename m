From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Sun, 24 Sep 2023 22:17:16 +0000
Message-ID: <252047.rc1335253187@nixpkgs.nixlore.dev>
In-Reply-To: <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1335253187
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -61,18 +62,15 @@ let
> [...]
> -    offlineCache = fetchYarnDeps {
> -      inherit yarnLock;
> -      hash = "sha256-v05Up6VMlYlvgUYQVYo+YfpcsMohliNfMgyjq6QymCI=";
> -    };
> +  quartoSrc = fetchFromGitHub {
> +    owner = "quarto-dev";
> +    repo = "quarto";
> +    rev = "a92906bbd004e3d8abc39b5f59346ca2a091d1e8";

Can you double check this? I think this version of rstudio is mountain hydrangea, and the `rstudio-mountain-hydrangea` branch of `quarto` is currently [01345470a8f80becb1e128be24f5](https://github.com/quarto-dev/quarto/commit/01345470a8f80becb1e128be24f59d2c34fb3a85).
