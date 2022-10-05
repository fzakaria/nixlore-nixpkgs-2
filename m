From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Wed, 05 Oct 2022 02:42:10 +0000
Message-ID: <191861.rc987490587@nixpkgs.nixlore.dev>
In-Reply-To: <191861.patch.fe21184360a6@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev> <191861.patch.fe21184360a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#discussion_r987490587
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -325,6 +325,7 @@ let
>          '');
>        } // optionalAttrs (data.listenHTTP != null && toInt (elemAt (splitString ":" data.listenHTTP) 1) < 1024) {
>          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];

It's my understanding that `CapabilityBoundingSet` and `AmbientCapabilities` are exact opposites of each other -- that is, `CapabilityBoundingSet` is a list of capabilities that shouldn't ever be granted to the process, while `AmbientCapabilities` is a list of capabilities to grant to the service (see [this SO answer](https://unix.stackexchange.com/a/581337)).

This being said, we should remove the `CapabilityBoundingSet` definition here, as it only serves to confuse. I'm guessing this works as is because the `AmbientCapabilities` trumps the bounding set within systemd? *shrugs*

(Do you know why it was even set in the first place? It's the exact opposite of what we want in this condition, it seems. Guessing it was just a mistake and nobody actually used it until now, or something?)
