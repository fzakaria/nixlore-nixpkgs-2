From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Sun, 15 Oct 2023 22:12:25 +0000
Message-ID: <260962.rc1359958950@nixpkgs.nixlore.dev>
In-Reply-To: <260962.rc1359666604@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.rc1359666604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1359958950
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,195 @@
> [...]
> +      };
> +    };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.inadyn = {
> +      description = "Update nameservers using inadyn";
> +      requires = [ "network-online.target" ];
> +      startAt = cfg.interval;

Yeah, that makes sense.
