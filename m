From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Sat, 22 Oct 2022 14:26:19 +0000
Message-ID: <197072.rc1002494576@nixpkgs.nixlore.dev>
In-Reply-To: <197072.r1152003228@nixpkgs.nixlore.dev>
References: <197072@nixpkgs.nixlore.dev> <197072.r1152003228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197072#discussion_r1002494576
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -0,0 +1,95 @@
> [...]
> +      }
> +    ];
> +
> +    systemd.services.xray = {
> +      description = "xray Daemon";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

I don't know this software so pardon my ignorance, but, does this absolutely require running as `root`? `systemd` has some fun features which will let you run most open source software without `root` these days.
