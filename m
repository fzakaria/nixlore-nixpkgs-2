From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: leverage systemd credentials
Date: Fri, 21 Jul 2023 06:53:56 +0000
Message-ID: <244356.rc1270291137@nixpkgs.nixlore.dev>
In-Reply-To: <244356.rc1269832422@nixpkgs.nixlore.dev>
References: <244356@nixpkgs.nixlore.dev> <244356.rc1269832422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244356#discussion_r1270291137
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -102,14 +110,25 @@ let
> [...]
> +  ];
> +
> +  makePasswordFile = users: path: listenerScope:
>      let
>        makeLines = store: file:
>          mapAttrsToList
> -          (n: u: "addLine ${escapeShellArg n} ${escapeShellArg u.${store}}")
> +          (n: u: ''addLine ${escapeShellArg n} "''$(systemd-creds cat ${userCredentialID listenerScope n store})"'')

Exactly. This is just for consistency and it is 1 step closer to using `SetCredentialEncrypted=`.
