From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Wed, 05 May 2021 15:23:44 +0000
Message-ID: <114419.rc626667439@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc615410443@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc615410443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r626667439
X-GitHub-Login: expipiplus1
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

being able to read just the registration files is probably better than having full access to each others state, but I'd have thought that it'd be possible to have a write-only directory from the perspective of these services. An alternative would be having some other privileged service keeping these in sync, much like users might manually copy over registration files for the current state of appservices.

As much as I hate to belabour the discussion on this excellent PR, these are quite important considerations from a security perspective given that these services shuttle around people private conversations.
