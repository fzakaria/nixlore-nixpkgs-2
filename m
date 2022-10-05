From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Wed, 05 Oct 2022 10:20:45 +0000
Message-ID: <191861.rc987764324@nixpkgs.nixlore.dev>
In-Reply-To: <191861.rc987490587@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev> <191861.rc987490587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#discussion_r987764324
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -325,6 +325,7 @@ let
>          '');
>        } // optionalAttrs (data.listenHTTP != null && toInt (elemAt (splitString ":" data.listenHTTP) 1) < 1024) {
>          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];

They aren't exact opposites, no. CapabilityBoundingSet controls what caps a program is allowed to utilise even when running as root. It is a whitelist of capabilities, and defaults to allowing all if unset. Ambient capabilities grants caps that are otherwise root reserved to non root executions. Thus both still have their place.

It was likely added as part of the service hardening that was conducted at some point. I don't have a link to the commit or PR handy.
