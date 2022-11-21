From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alps: fixes for service hardening and Hydra failure
Date: Mon, 21 Nov 2022 13:25:34 +0000
Message-ID: <202187.rc1028034264@nixpkgs.nixlore.dev>
In-Reply-To: <202187.rc1028029035@nixpkgs.nixlore.dev>
References: <202187@nixpkgs.nixlore.dev> <202187.rc1028029035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202187#discussion_r1028034264
X-GitHub-Login: NickCao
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

Didn't realize that it is interpreted in this way, what about writing it as `"~@privileged" "~@obsolete"` which is more readable.
