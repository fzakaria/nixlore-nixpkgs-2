From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitlab: Add options to tame GitLab's memory usage somewhat
Date: Mon, 12 Apr 2021 11:39:50 +0000
Message-ID: <118898.rc611553787@nixpkgs.nixlore.dev>
In-Reply-To: <118898.rc610902789@nixpkgs.nixlore.dev>
References: <118898@nixpkgs.nixlore.dev> <118898.rc610902789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118898#discussion_r611553787
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1145,7 +1251,11 @@ in {
> [...]
>          Restart = "on-failure";
>          WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
> -        ExecStart = "${cfg.packages.gitlab.rubyEnv}/bin/puma -C ${cfg.statePath}/config/puma.rb -e production";
> +        ExecStart = "${cfg.packages.gitlab.rubyEnv}/bin/puma "
> +                    + "-e production "
> +                    + "-C ${cfg.statePath}/config/puma.rb "
> +                    + "-w ${cfg.puma.workers} "
> +                    + "-t ${cfg.puma.threadsMin}:${cfg.puma.threadsMax} ";

Only if the attribute name assigned to changes, which isn't common enough to worry about and not worth sacrificing readability over. The original formatting was done by `nix-mode`'s SMIE indenter, which often indents code more naturally than `nixpkgs-fmt` imo. Either way, it's replaced by `concatStringsSep " "` now.
