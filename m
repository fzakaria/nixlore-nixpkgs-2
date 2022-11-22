From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Tue, 22 Nov 2022 22:19:36 +0000
Message-ID: <202408.rc1029872873@nixpkgs.nixlore.dev>
In-Reply-To: <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1029872873
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -190,12 +220,53 @@ in {
> [...]
> +              description = "Number of threads this process should use for executing jobs.";
> +            };
> +          };
> +        });
> +        default = {
> +          all = {
> +            jobClasses = [ ];
> +            threads = cfg.sidekiqThreads;

```suggestion
            threads = 25;
```

https://github.com/NixOS/nixpkgs/actions/runs/3526803585/jobs/5915148238 failing because:
> Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
