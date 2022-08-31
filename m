From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: Use the package specified in networking.firewall.package
Date: Wed, 31 Aug 2022 16:44:52 +0000
Message-ID: <181334.rc959807000@nixpkgs.nixlore.dev>
In-Reply-To: <181334.rc954973515@nixpkgs.nixlore.dev>
References: <181334@nixpkgs.nixlore.dev> <181334.rc954973515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181334#discussion_r959807000
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
> @@ -319,7 +319,7 @@ in
>          }
>        ];
>  
> -      environment.systemPackages = [ pkgs.iptables ];
> +      environment.systemPackages = optional (!config.networking.firewall.enable) config.networking.firewall.package;

Sorry, took a bit longer, it took me a while to grok this :-)

`nat.nix` works like this: in case the firewall is enabled, it sets some `extra[Stop]Commands` in `networking.firewall` containing iptables invocations, otherwise, it registers a new standalone systemd service, running the same scripts only.

Apparently `config.networking.firewall.package` is not used only for the firewall, but for the nat module, too, even if the firewall is disabled. It's not pretty, but that's what we're stuck for now I guess.

I think we can just set
```
environment.systemPackages = [ config.networking.firewall.package ];
```

in `nat.nix` in case nat is enabled. In case the firewall is also enabled, both modules add the same identical package to `environment.systemPackages`, which should just deduplicate without any error, and is probably less confusing.

We should still add a comment next to the line explaining this.
