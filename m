From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/acme: Features and bug fixes
Date: Sat, 18 Dec 2021 15:24:08 +0000
Message-ID: <147784.rc771835947@nixpkgs.nixlore.dev>
In-Reply-To: <147784.patch.65f1b8c6ae2f@nixpkgs.nixlore.dev>
References: <147784@nixpkgs.nixlore.dev> <147784.patch.65f1b8c6ae2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147784#discussion_r771835947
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

I don't believe lego requests that capability, so we likely need both statements here.
