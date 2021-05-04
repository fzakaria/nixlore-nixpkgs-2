From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Tue, 04 May 2021 20:15:47 +0000
Message-ID: <114419.rc626075439@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc615410443@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc615410443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r626075439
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

So I did some experimenting and from what I can tell nothing can access the StateDirectory except the one service when DynamicUser is set. It seems to be because systemd stores DynamicUser state data in /var/lib/private and handles permissions while the service is running. So synapse can't access registration files inside those directories at all whether the appservice is running or not. From what I remember permissions wasn't a problem, its just the DynamicUser implementation in systemd prevents any access to state data by other services.

I think I'm going too leave the implementation as it is because of the permissions and data storage headache when dealing with DynamicUser. I see the security of advantage of preventing appservices from accessing other appservice's sensitive information. But I don't know how to get DynamicUser to work without requiring a user to manually copy things. Maybe we can use systemd's InaccessiblePaths to get the same effect.

But if anyone has any ideas to get around this, let me know or feel free to send a PR to this branch.
