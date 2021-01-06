From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Wed, 06 Jan 2021 20:12:28 +0000
Message-ID: <108402.rc552939468@nixpkgs.nixlore.dev>
In-Reply-To: <108402.rc552934151@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev> <108402.rc552934151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#discussion_r552939468
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appgate-sdp.nix b/nixos/modules/programs/appgate-sdp.nix
> @@ -0,0 +1,19 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf config.programs.appgate-sdp.enable {
> +    boot.kernelModules = [ "tun" ];
> +    environment.systemPackages = [ pkgs.appgate-sdp ];
> +    services.dbus.packages = [ pkgs.appgate-sdp ];
> +    systemd.packages = [ pkgs.appgate-sdp ];

it does work for me though, but I'm going to give it another test
