From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Wed, 06 Jan 2021 19:59:34 +0000
Message-ID: <108402.rc552934151@nixpkgs.nixlore.dev>
In-Reply-To: <108402.patch.239fa096b47e@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev> <108402.patch.239fa096b47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#discussion_r552934151
X-GitHub-Login: aanderse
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

Awesome! :tada: 

Unfortunately there is [bug](https://github.com/NixOS/nixpkgs/issues/81138) in NixOS... so additional to this you should add something like this:

```
systemd.services.appgate-dumb-resolver.wantedBy =  [ "multi-user.target" ];
systemd.services.appgatedriver.wantedBy =  [ "multi-user.target" ];
systemd.services.appgate-dumb-resolver.wantedBy =  [ "multi-user.target" ];
systemd.services.appgate-resolver.wantedBy =  [ "multi-user.target" ];
```
