From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Wed, 28 Apr 2021 17:51:41 +0000
Message-ID: <120940.rc622410099@nixpkgs.nixlore.dev>
In-Reply-To: <120940.rc622377845@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.rc622377845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r622410099
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -0,0 +1,174 @@
> [...]
> +          local = (isPathType cfg.repository);
> +        }} ${lib.escapeShellArg cfg.repository} ${repositoryDirectory}
> +      fi
> +
> +      # Ensure that if cfg.repository is changed, origin is updated
> +      ${gitWithRepo} remote set-url origin ${lib.escapeShellArg cfg.repository}
> +
> +      ${gitWithRepo} fetch origin ${lib.escapeShellArg cfg.branch}

Hmm, so it doesn't need to be added as a remote to fetch from it? interesting

I wonder if it would be better to create a fresh git repository instead of cloning in that case
