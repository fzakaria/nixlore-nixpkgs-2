From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 08 Jul 2020 21:45:05 +0000
Message-ID: <92468.rc451842863@nixpkgs.nixlore.dev>
In-Reply-To: <92468.rc451789020@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.rc451789020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r451842863
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
> @@ -0,0 +1,55 @@
> [...]
> +      services.jitsi-videobridge.openFirewall = true;
> +
> +      networking.firewall.allowedTCPPorts = [ 80 443 ];
> +
> +      services.nginx.virtualHosts.server = {
> +        enableACME = true;
> +        forceSSL = true;
> +      };

I think there is no universal standard among NixOS modules here, and one could probably have a long and tiring debate. Other modules for services that can not be used without TLS either don't set it in the module. We have a note in the documentation that users _probably_ want to enable it.
Some `rg enableACME nixos` reveals that most modules that _do_ set it, just set it to `mkDefault true`, which I will do now as well.
