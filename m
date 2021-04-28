From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Wed, 28 Apr 2021 17:53:39 +0000
Message-ID: <120940.rc622411588@nixpkgs.nixlore.dev>
In-Reply-To: <120940.rc622377845@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.rc622377845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r622411588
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

Confirmed the fresh git repo works, going to switch to that
