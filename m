From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Mon, 17 Aug 2020 21:39:57 +0000
Message-ID: <94804.rc471790110@nixpkgs.nixlore.dev>
In-Reply-To: <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r471790110
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +        # Wait a bit, with the effect of bundling up file changes into a single
> +        # run of this script and hopefully a single restart.
> +        sleep 10
> +        if systemctl is-active --quiet hercules-ci-agent.service; then
> +          if ${testCommand}; then
> +            systemctl restart hercules-ci-agent.service
> +          else
> +            echo 1>&2 "WARNING: Not restarting agent because config is not valid at this time."

How about using `testCommand` in the main services `preStart` script, failing if it's invalid? I believe this would make system activation fail already
