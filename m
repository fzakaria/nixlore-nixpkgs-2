From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Thu, 29 Sep 2022 17:19:27 +0000
Message-ID: <191231.rc983833473@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982798270@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982798270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r983833473
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/birdsitelive.nix b/nixos/modules/services/networking/birdsitelive.nix
> @@ -0,0 +1,442 @@
> [...]
> +        packages = with pkgs; [
> +          dotnetCorePackages.aspnetcore_3_1
> +        ];
> +      };
> +
> +      description = "BirdsiteLIVE Twitter to ActivityPub bridge";
> +      bindsTo = [ "birdsitelive-config.service" ];
> +      after = [ "birdsitelive-config.service" "network-online.target" "postgresql.service" ];

Is it necessary to explicitly list `network.target` if `network-online.target` itself is already ordered after it?

`network-online.target` is sensible for this service because it cannot function properly without a connection to the Internet.
