From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 11:50:30 +0000
Message-ID: <121895.rc627347909@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627308933@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627308933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627347909
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,111 @@
> [...]
> +          DynamicUser = true;
> +          Group = "nogroup";
> +          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +          ProtectSystem = "strict";
> +          ProtectHome = true;
> +          PrivateTmp = true;
> +          PrivateDevices = true;
> +          PrivateNetwork = false; # needs full network access

I put that in there, because I've seen it in other modules as to show that I've evaluated every single option in the sandboxing part of the manual, but I can remove it if you like.
