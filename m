From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Tue, 22 Nov 2022 22:41:00 +0000
Message-ID: <202408.rc1029885347@nixpkgs.nixlore.dev>
In-Reply-To: <202408.rc1029872873@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.rc1029872873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1029885347
X-GitHub-Login: vivlim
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

thanks for taking a look, I made `threads` accept a null value which causes fallback to `cfg.sidekiqThreads`, and then made the default `cfg.sidekiqProcesses` specify null.
