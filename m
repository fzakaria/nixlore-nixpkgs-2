From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Mon, 19 Apr 2021 01:03:26 +0000
Message-ID: <114419.rc615488894@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc615410443@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc615410443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r615488894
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

I wanted to use DynamicUser originally. The main issue is permissions. It got really complicated to ensure synapse gets access to registration files for each appservice, since they would all get their own user. And systemd has a lot of rules for DynamicUser that makes this even more difficult - you can't just add synapse user to the relevant group or add the Dynamic user to synapse's group.

One user for all of them is much easier to setup permissions and it allows them all to store data in one folder. With this method, you can add the appservice, and the registration files are seamlessly created and added to synapse in one rebuild.
