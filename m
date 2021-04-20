From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Tue, 20 Apr 2021 18:45:08 +0000
Message-ID: <119966.rc616948916@nixpkgs.nixlore.dev>
In-Reply-To: <119966.rc616926036@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.rc616926036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r616948916
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  devshellSrc = fetchTarball {
> +    url = "https://github.com/numtide/devshell/archive/${devshellGitRev}.tar.gz";
> +    sha256 = "1px9cqfshfqs1b7ypyxch3s3ymr4xgycy1krrcg7b97rmmszvsqr";
> +  };
> +
> +  pkgs = import nixpkgsSrc { inherit system; };
> +  devshell = import devshellSrc { inherit system pkgs; };

> Technically correct solution would be to pass the historic version of nixpkgs that devshell was developed against, but that's quite expensive.

I can see the problem. For the reasonable future, I think `devshell` will be well maintained and any breakage will be resolved within days, not weeks.

The problem manifests once/if (core) maintainers or the CI becomes heavily dependent on it. By then, devshell, whose stated objective is to completment `mkShell` here in nixpkgs, will either be already upstreamed or heavily maintained.

Historical nixpkgs, without further guardrails, would imply historical nixpkgs-fmt, historical nixpkgs-review, etc, etc.

I think cost benefit tips slightly towards accepting the risk that it (might evnetually maybe) break. ... and fix it when we get there.
