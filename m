From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: wait for network-online.target
Date: Fri, 30 Dec 2022 22:32:45 +0000
Message-ID: <208377.rc1059536967@nixpkgs.nixlore.dev>
In-Reply-To: <208377.patch.b8ac7d3f120a@nixpkgs.nixlore.dev>
References: <208377@nixpkgs.nixlore.dev> <208377.patch.b8ac7d3f120a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208377#discussion_r1059536967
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

I'm reading https://www.freedesktop.org/software/systemd/man/systemd.special.html and wonder whether network.target should not be removed here (just append network-online.target). Thoughts?
