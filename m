From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitlab: Add options to tame GitLab's memory usage somewhat
Date: Fri, 09 Apr 2021 21:01:25 +0000
Message-ID: <118898.rc610902789@nixpkgs.nixlore.dev>
In-Reply-To: <118898.patch.6389170b3927@nixpkgs.nixlore.dev>
References: <118898@nixpkgs.nixlore.dev> <118898.patch.6389170b3927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118898#discussion_r610902789
X-GitHub-Login: SuperSandro2000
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

```suggestion
        ExecStart = "${cfg.packages.gitlab.rubyEnv}/bin/puma "
          + "-e production "
          + "-C ${cfg.statePath}/config/puma.rb "
          + "-w ${cfg.puma.workers} "
          + "-t ${cfg.puma.threadsMin}:${cfg.puma.threadsMax} ";
```
