From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Mon, 14 Feb 2022 13:16:06 +0000
Message-ID: <111518.rc805829775@nixpkgs.nixlore.dev>
In-Reply-To: <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r805829775
X-GitHub-Login: nh2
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

@Jaculabilis What was the motivation Nebula have to start before `sshd`?

In my setups, SSH is completely independent from the VPN and needs to be available for debugging even if something is wrong with the VPN, som I'm wondering if this could be made optional.
