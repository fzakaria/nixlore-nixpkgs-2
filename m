From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: Add `restartTrigger` for config file
Date: Wed, 06 Sep 2023 03:05:32 +0000
Message-ID: <253491.rc1316662056@nixpkgs.nixlore.dev>
In-Reply-To: <253491.patch.dae0e2227485@nixpkgs.nixlore.dev>
References: <253491@nixpkgs.nixlore.dev> <253491.patch.dae0e2227485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253491#discussion_r1316662056
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -200,6 +200,10 @@ in
>              after = [ "basic.target" "network.target" ];
>              before = [ "sshd.service" ];
>              wantedBy = [ "multi-user.target" ];
> +            # Restart nebula when the config file changes.
> +            # Without this, we may get "Current command vanished from the unit file"
> +            # when the file changes and systemd will _not_ restart it.
> +            restartTriggers = [ configFile ];

I am not sure what "Current command vanished from the unit file" means and how it affects service restarting.

However, I do not think adding `restartTriggers` makes any difference.  All `restartTriggers` does is adding `X-Restart-Triggers = your-triggers` to the service file.
- Since this directive starts with `X-`, systemd ignores it.
- Also, the logic of restarting services in `switch-to-configuration.pl` does not do anything special for it.  And `configFile` has already been used in `ExecStart`.  So there is no difference after adding `restartTriggers` from the perspective of `switch-to-configuration.pl`.
