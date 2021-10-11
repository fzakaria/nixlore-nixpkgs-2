From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add lfs option to allow enabling and installing lfs easily
Date: Mon, 11 Oct 2021 16:20:18 +0000
Message-ID: <141255.rc726288535@nixpkgs.nixlore.dev>
In-Reply-To: <141255.patch.c84b55bbe686@nixpkgs.nixlore.dev>
References: <141255@nixpkgs.nixlore.dev> <141255.patch.c84b55bbe686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141255#discussion_r726288535
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -31,15 +31,39 @@ in
> [...]
> +          clean = "git-lfs clean -- %f";
> +          smudge = "git-lfs smudge -- %f";
> +          process = "git-lfs filter-process";
> +          required = true;
> +        };
> +      };
> +    })
> +  ];

```suggestion
  config = mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ]
      ++ lib.optional cfg.lfs.enable cfg.lfs.package;

    environment.etc.gitconfig = mkIf (cfg.finalConfig != {}) {
      text = generators.toGitINI cfg.finalConfig;
    };

    programs.git.finalConfig = recursiveUpdate
      (optionalAttrs cfg.lfs.enable {
        filter.lfs = {
          clean = "git-lfs clean -- %f";
          smudge = "git-lfs smudge -- %f";
          process = "git-lfs filter-process";
          required = true;
        };
      })
      cfg.config;
  };
```
