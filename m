From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hqplayerd: init
Date: Thu, 22 Jul 2021 02:32:10 +0000
Message-ID: <126798.rc674460663@nixpkgs.nixlore.dev>
In-Reply-To: <126798.patch.05cba47810d3@nixpkgs.nixlore.dev>
References: <126798@nixpkgs.nixlore.dev> <126798.patch.05cba47810d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126798#discussion_r674460663
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/hqplayerd.nix b/nixos/modules/services/audio/hqplayerd.nix
> @@ -0,0 +1,81 @@
> [...]
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ 8088 ];
> +    };
> +
> +    services.udev.packages = [ pkg ];
> +
> +    systemd.services.hqplayerd = {
> +        description = "HQPlayer daemon";

Please keep consistent indentation - 2 spaces per level.
