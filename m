From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alps: fixes for service hardening and Hydra failure
Date: Mon, 21 Nov 2022 16:23:31 +0000
Message-ID: <202187.rc1028262937@nixpkgs.nixlore.dev>
In-Reply-To: <202187.rc1028029035@nixpkgs.nixlore.dev>
References: <202187@nixpkgs.nixlore.dev> <202187.rc1028029035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202187#discussion_r1028262937
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -122,8 +122,10 @@ in {
>          RestrictNamespaces = true;
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
> +        SocketBindAllow = cfg.port;
> +        SocketBindDeny = "any";
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = [ "@system-service @resources" "~@privileged @obsolete" ];
> +        SystemCallFilter = [ "@system-service" "~@privileged @obsolete" ];

I grepped through `nixpkgs` for `@privileged` and I can find both `"~@privileged @obsolete"` and `"~@privileged" "~@obsolete"` with the former one maybe being slightly more common but not by much. However, since it's not easily possible to tell what is going on without reading the systemd documentation anyway, I think both are equally unreadable.
