From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Tue, 27 Dec 2022 19:34:23 +0000
Message-ID: <205636.rc1057875174@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1052254365@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1052254365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1057875174
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,160 @@
> [...]
> +          STNOUPGRADE = "yes";
> +          inherit (cfg);
> +        } // config.networking.proxy.envVars;
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          Restart = "on-failure";
> +          SuccessExitStatus = "2 3 4";
> +          RestartForceExitStatus="3 4";

Oh, I didn't see your response. In any case, I do think that it should be restarted on failure. It's akin to a web-server and IMO those shouldn't just die forever when things go wrong.

If you like, I could introduce an option `restartOnFailure` or something similar to give users the power to decide for themselves. Or if you're fine with things as they are, you can leave this resolved.
