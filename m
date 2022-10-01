From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Sat, 01 Oct 2022 19:18:01 +0000
Message-ID: <191231.rc985135073@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982798270@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982798270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r985135073
X-GitHub-Login: SuperSandro2000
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

network-online.target does not necessarily mean there is an internet connection, only the link is up and ready. Also it is good practice to list both because network-online.target might be disabled because it is prone to delaying boot.
