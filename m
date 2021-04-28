From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Wed, 28 Apr 2021 17:08:00 +0000
Message-ID: <120940.rc622377845@nixpkgs.nixlore.dev>
In-Reply-To: <120940.patch.422f3a4ef34e@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.patch.422f3a4ef34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r622377845
X-GitHub-Login: Gabriella439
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

I think you can simplify this and make it more "pure" by doing this:

```suggestion
      ${gitWithRepo} fetch ${lib.escapeShellArg cfg.repository} ${lib.escapeShellArg cfg.branch}
```
