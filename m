From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Wed, 05 May 2021 15:00:29 +0000
Message-ID: <114419.rc626647280@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc615410443@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc615410443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r626647280
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservices/default.nix b/nixos/modules/services/misc/matrix-appservices/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;
> +
> +        User = "matrix-appservice";

I would think the main goal of DynamicUser is to prevent each appservice from reading another's file. Wouldn't a directory containing all registration files - which all appservices can access - defeat the point of DynamicUser?
