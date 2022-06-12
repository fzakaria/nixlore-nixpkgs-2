From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sun, 12 Jun 2022 13:21:26 +0000
Message-ID: <175919.rc895173935@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r895173935
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,185 @@
> [...]
> +      export $(cat ${environmentFile} | xargs);
> +      ${pkg}/bin/healthchecks-manage "$@"
> +    EOF
> +  '');
> +in
> +{
> +  options.services.healthchecks = {
> +    enable = mkEnableOption "healthchecks";

This would be a good spot to include the expectation that generally this software is to be run behind a reverse proxy. I didn't see any instructions in upstream documentation so presumably this is a trivial task and simply mentioning a reverse proxy is sufficient.
