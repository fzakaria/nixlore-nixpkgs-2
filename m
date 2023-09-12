From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow enabling QUIC packet routing using eBPF
Date: Tue, 12 Sep 2023 13:16:37 +0000
Message-ID: <254440.rc1323029665@nixpkgs.nixlore.dev>
In-Reply-To: <254440.rc1320837058@nixpkgs.nixlore.dev>
References: <254440@nixpkgs.nixlore.dev> <254440.rc1320837058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254440#discussion_r1323029665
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

> Does nginx drop them in its webserver?

I've run getcaps on a worker process and it does not.

```
 ➜ getpcaps 11070
11070: cap_net_bind_service,cap_net_admin,cap_sys_admin,cap_sys_resource,cap_bpf=eip
```
