From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expressvpn: init at 3.25.0.13
Date: Tue, 31 May 2022 07:02:45 +0000
Message-ID: <175140.rc885271361@nixpkgs.nixlore.dev>
In-Reply-To: <175140.patch.feff6ddbe7b9@nixpkgs.nixlore.dev>
References: <175140@nixpkgs.nixlore.dev> <175140.patch.feff6ddbe7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175140#discussion_r885271361
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/expressvpn.nix b/nixos/modules/services/networking/expressvpn.nix
> @@ -0,0 +1,20 @@
> [...]
> +    '';
> +  };
> +
> +  config = lib.mkIf config.services.expressvpn.enable {
> +    boot.kernelModules = [ "tun" ];
> +
> +    environment.systemPackages = [ pkgs.expressvpn ];
> +    systemd.packages = [ pkgs.expressvpn ];

I think this also needs `systemd.services.expressvpn.wantedBy = [ "multi-user.target" ]` to make it work on `nixos-rebuild switch` or am I mistaken here?
