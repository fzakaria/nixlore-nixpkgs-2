From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bird: run service as non-root user, add test for reload
Date: Sun, 27 Feb 2022 08:26:32 +0000
Message-ID: <162056.rc815405316@nixpkgs.nixlore.dev>
In-Reply-To: <162056.patch.6e389e63678f@nixpkgs.nixlore.dev>
References: <162056@nixpkgs.nixlore.dev> <162056.patch.6e389e63678f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162056#discussion_r815405316
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -72,21 +73,14 @@ in
> [...]
>          Restart = "on-failure";
> -        # We need to start as root so bird can open netlink sockets i.e. for ospf
> -        ExecStart = "${pkgs.bird}/bin/bird -c /etc/bird/bird2.conf -u bird2 -g bird2";
> -        ExecReload = "/bin/sh -c '${pkgs.bird}/bin/bird -c /etc/bird/bird2.conf -p && ${pkgs.bird}/bin/birdc configure'";
> +        User = "bird2";
> +        Group = "bird2";
> +        ExecStart = "${pkgs.bird}/bin/bird -c /etc/bird/bird2.conf";
> +        ExecReload = "${pkgs.bird}/bin/birdc configure";

bird itself would check the config on configure anyway.
