From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: wait for network-online.target
Date: Fri, 30 Dec 2022 23:28:39 +0000
Message-ID: <208377.rc1059546871@nixpkgs.nixlore.dev>
In-Reply-To: <208377.rc1059536967@nixpkgs.nixlore.dev>
References: <208377@nixpkgs.nixlore.dev> <208377.rc1059536967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208377#discussion_r1059546871
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -302,7 +302,7 @@ in
>              mkConfigFile = pkgs.writeText "cloudflared.yml" (builtins.toJSON fullConfig);
>            in
>            nameValuePair "cloudflared-tunnel-${name}" ({
> -            after = [ "network.target" ];
> +            after = [ "network-online.target" ];

Yes, with only network-online.target the service doesn't get shutdown cleanly. So conserving network.target and adding network-online.target is the way to go.
