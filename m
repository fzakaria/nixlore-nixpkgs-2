From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add PAT support
Date: Tue, 19 Jul 2022 10:51:22 +0000
Message-ID: <181823.rc924350496@nixpkgs.nixlore.dev>
In-Reply-To: <181823.patch.68a101f5d266@nixpkgs.nixlore.dev>
References: <181823@nixpkgs.nixlore.dev> <181823.patch.68a101f5d266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181823#discussion_r924350496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/default.nix b/nixos/modules/services/continuous-integration/github-runner/default.nix
> @@ -213,7 +217,10 @@ in
>                if [[ -e "$STATE_DIRECTORY/${newConfigTokenFilename}" ]]; then
>                  echo "Configuring GitHub Actions Runner"
> 
> -                token=$(< "$STATE_DIRECTORY"/${newConfigTokenFilename})
> +                token=$(${pkgs.python3}/bin/python3 ${./query_registration_token.py} \

Use python.interpreter to get the path to the python binary.
