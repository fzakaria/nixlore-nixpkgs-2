From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Tue, 05 Jan 2021 11:37:57 +0000
Message-ID: <105877.rc551879189@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc550751319@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc550751319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r551879189
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +            url = "https://api.${domain}/repos/${owner}/${repo}/tarball/pull/${head pr}/head";
> +          } // optionalAttrs (args?sha256) { inherit sha256; });
> +        }] # default
> +        (fetchTarball {
> +          url = "https://${domain}/${owner}/${repo}/archive/${rev}.tar.gz";
> +            inherit name;
> +        });
> +        gitlab-fetch = fetchTarball ({

> Please do, as it seems to break evaluation (see below the details of grahamcofborg-eval): https://nixos.org/manual/nix/stable/#builtin-fetchTarball.

Since the last rebase on master I started having trouble with `fetchFromGitHub` as well :cry:
I am switching everything to fetchzip, I hope this will be alright for grahamcofborg-eval...
