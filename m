From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Tue, 20 Apr 2021 18:08:52 +0000
Message-ID: <119966.rc616926036@nixpkgs.nixlore.dev>
In-Reply-To: <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r616926036
X-GitHub-Login: fricklerhandwerk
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

I see a fundamental problem here: There is no way to introduce breaking changes in `nixpkgs` that touch `devshell` without patching the latter along. Otherwise the shell will simply break. We just added quite an arbitrary dependency.

Technically correct solution would be to pass the historic version of `nixpkgs` that `devshell` was developed against, but that's quite expensive.
