From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Thu, 05 Aug 2021 20:47:14 +0000
Message-ID: <132319.rc683776077@nixpkgs.nixlore.dev>
In-Reply-To: <132319.rc680940699@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.rc680940699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r683776077
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -0,0 +1,174 @@
> [...]
> +          RestartSec = "30";
> +        };
> +      };
> +
> +      systemd.user.services.opensnitch-ui = {
> +        description = "opensnitch firewall UI process";
> +        wantedBy = [ "graphical-session.target" ];
> +        partOf = [ "graphical-session.target" ];

Yeah this is the graphical client application which runs in the background of the user session and displays the popup windows. Maybe we should start by just packaging the opensnitch daemon only?
