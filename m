From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nncp: add caller and daemon services
Date: Tue, 29 Aug 2023 07:51:59 +0000
Message-ID: <249175.rc1308367182@nixpkgs.nixlore.dev>
In-Reply-To: <249175.rc1307886980@nixpkgs.nixlore.dev>
References: <249175@nixpkgs.nixlore.dev> <249175.rc1307886980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249175#discussion_r1308367182
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
> @@ -0,0 +1,131 @@
> [...]
> +      daemon = {
> +        enable = mkEnableOption ''
> +          NNCP TCP synronization daemon.
> +          The daemon will take configuration from
> +          [](#opt-programs.nncp.settings)
> +        '';
> +        socketActivation = {
> +          enable = mkEnableOption ''

The socket activation is designed to work with [UCSPI-TCP](http://cr.yp.to/ucspi-tcp.html) and not systemd, so I don't use it and haven't tested it well. I also run the daemon persistently for the sake of periodic multicast announcements.
