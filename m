From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Mon, 14 Feb 2022 15:17:01 +0000
Message-ID: <111518.rc805947955@nixpkgs.nixlore.dev>
In-Reply-To: <111518.rc805829775@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.rc805829775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r805947955
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -0,0 +1,219 @@
> [...]
> +        in
> +        {
> +          # Create systemd service for Nebula.
> +          "nebula@${netName}" = {
> +            description = "Nebula VPN service for ${netName}";
> +            wants = [ "basic.target" ];
> +            after = [ "basic.target" "network.target" ];
> +            before = [ "sshd.service" ];

We followed the example of the systemd script that nebula provided [here](https://github.com/slackhq/nebula/blob/master/examples/service_scripts/nebula.service). I think it's probably best to minimize how opinionated our nebula module is compared to the defaults provided by Slack.
