From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Fri, 24 Jun 2022 10:09:53 +0000
Message-ID: <178441.rc905922933@nixpkgs.nixlore.dev>
In-Reply-To: <178441.patch.3bc8ef9b9bec@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev> <178441.patch.3bc8ef9b9bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#discussion_r905922933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11491,6 +11491,14 @@ with pkgs;
> [...]
>    woff2 = callPackage ../development/web/woff2 { };
>  
> +  woodpecker-agent = callPackage ../development/tools/continuous-integration/woodpecker/agent.nix { };
> +
> +  woodpecker-cli = callPackage ../development/tools/continuous-integration/woodpecker/cli.nix { };
> +
> +  woodpecker-server = callPackage ../development/tools/continuous-integration/woodpecker/server.nix {
> +    woodpecker-frontend = callPackage ../development/tools/continuous-integration/woodpecker/frontend.nix { };

This should be available in passthru.
