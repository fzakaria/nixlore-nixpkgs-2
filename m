From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow enabling QUIC packet routing using eBPF
Date: Tue, 12 Sep 2023 13:09:59 +0000
Message-ID: <254440.rc1323020298@nixpkgs.nixlore.dev>
In-Reply-To: <254440.rc1320837058@nixpkgs.nixlore.dev>
References: <254440@nixpkgs.nixlore.dev> <254440.rc1320837058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254440#discussion_r1323020298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1224,8 +1246,8 @@ in
>          # New file permissions
>          UMask = "0027"; # 0640 / 0750
>          # Capabilities
> -        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
> -        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ] ++ optionals cfg.enableQuicBPF [ "CAP_SYS_ADMIN" "CAP_NET_ADMIN" ];
> +        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ] ++ optionals cfg.enableQuicBPF [ "CAP_SYS_ADMIN" "CAP_NET_ADMIN" ];

A similar implementation of this can be found at https://github.com/SuperSandro2000/nixos-modules/blob/master/modules/nginx.nix
