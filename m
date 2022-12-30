From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: wait for network-online.target
Date: Fri, 30 Dec 2022 22:36:27 +0000
Message-ID: <208377.rc1059537673@nixpkgs.nixlore.dev>
In-Reply-To: <208377.rc1059536967@nixpkgs.nixlore.dev>
References: <208377@nixpkgs.nixlore.dev> <208377.rc1059536967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208377#discussion_r1059537673
X-GitHub-Login: bjornfor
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

The idea being that After=network.target will ensure proper shutdown of the service when the system gets powered off. I'm not sure what network-online.target does there. I'm guessing NOP?
