From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Fri, 23 Sep 2022 05:22:31 +0000
Message-ID: <189807.rc978273749@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc975923679@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc975923679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r978273749
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -0,0 +1,108 @@
> [...]
> +    users.users = mkIf (cfg.user == "uptimekuma") {
> +      uptimekuma = {
> +        isSystemUser = true;
> +        group = cfg.group;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "uptimekuma") { uptimekuma = { }; };

Hi @aanderse @RaitoBezarius, thinking back about this question and reading a little bit more the code of the upstream project, I've decided to open a PR upstream to have the database copied with the right permissions in the StateDirectory and be able to write a more clean module (see [here](https://github.com/louislam/uptime-kuma/pull/2119)). For now, I've rewritten the module and included a patch, and I'd be happy if we could merge the PR with the patch for now. When/if the upstream PR is included in a release, I'll simply remove the patch. What do you think about this solution ?
