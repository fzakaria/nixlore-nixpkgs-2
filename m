From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 08 Jul 2020 19:52:36 +0000
Message-ID: <92468.rc451789020@nixpkgs.nixlore.dev>
In-Reply-To: <92468.patch.3f68a83c8898@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.patch.3f68a83c8898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r451789020
X-GitHub-Login: Ma27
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

Can't we do this in the module itself (probably behind some kind of `useTLS`-option)? While testing it in a local network I realized that it isn't even possible to use jitsi without TLS.
