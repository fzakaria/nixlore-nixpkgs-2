From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Wed, 05 May 2021 18:05:54 +0000
Message-ID: <114419.rc626787628@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc615410443@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc615410443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r626787628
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

Ahh I see your right we are worried about the case of, for example, whatsapp accessing the database of the discord appservice. Which could pose a security issue. 

So then instead of a separate folder or getting another service to manage it, could we make use of `InaccessiblePath`? We could forbid each appservice from accessing any other appservice's state directory but keep them running on the same user. That way permissions can be controlled in a much cleaner way - I prefer the one user/group for permission control. And matrix-synapse is the one service we always trust to get access to all appservice's paths.
