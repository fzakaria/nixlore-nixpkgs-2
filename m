From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Wed, 04 Oct 2023 00:36:52 +0000
Message-ID: <202488.rc1345014960@nixpkgs.nixlore.dev>
In-Reply-To: <202488.patch.8593cc09e65d@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev> <202488.patch.8593cc09e65d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#discussion_r1345014960
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cjdns.nix b/nixos/tests/cjdns.nix
> @@ -7,6 +7,9 @@ let
>      { ... }:
>      { services.cjdns.enable = true;
>  
> +      # Occupies port 53 otherwise
> +      services.resolved.enable = false;

CJDNS is actually unrelated to DNS (at least in a direct sense), this shouldn't be necesarry
