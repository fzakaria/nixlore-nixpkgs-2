From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Tue, 15 Feb 2022 23:29:34 +0000
Message-ID: <111518.rc807404760@nixpkgs.nixlore.dev>
In-Reply-To: <111518.rc805829775@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.rc805829775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r807404760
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

According to the discussion on [the PR that added this line to the example service config](https://github.com/slackhq/nebula/pull/317), `Before=` changes the order but doesn't create a dependency. The submitter's testing had Nebula fail to start and sshd start fine afterwards. @nh2 are you seeing something different?
