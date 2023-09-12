From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pypaBuildHook: fix conflicts via propagated inputs
Date: Tue, 12 Sep 2023 15:18:11 +0000
Message-ID: <254547.rc1323205608@nixpkgs.nixlore.dev>
In-Reply-To: <254547.patch.c57e6b692ab0@nixpkgs.nixlore.dev>
References: <254547@nixpkgs.nixlore.dev> <254547.patch.c57e6b692ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254547#discussion_r1323205608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -66,7 +66,47 @@ in {
> [...]
> +          version = "1.0.0"
> +        '';
> +        # the source of the example project
> +        projectSource = pkgs.runCommand "my-project-source" {} ''
> +          mkdir -p $out/src
> +          cp ${pyprojectToml} $out/pyproject.toml
> +          touch $out/src/__init__.py
> +        '';

not sure if we should move that into a directory file structure to keep things simpler
