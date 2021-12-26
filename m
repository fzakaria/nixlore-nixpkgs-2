From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/acme: Features and bug fixes
Date: Sun, 26 Dec 2021 10:47:02 +0000
Message-ID: <147784.rc775225258@nixpkgs.nixlore.dev>
In-Reply-To: <147784.rc771835947@nixpkgs.nixlore.dev>
References: <147784@nixpkgs.nixlore.dev> <147784.rc771835947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147784#discussion_r775225258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -322,7 +324,7 @@ let
>            fi
>          '');
>        } // optionalAttrs (data.listenHTTP != null && toInt (elemAt (splitString ":" data.listenHTTP) 1) < 1024) {
> -        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];

Fair enough.
