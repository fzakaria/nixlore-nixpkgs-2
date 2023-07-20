From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: leverage systemd credentials
Date: Thu, 20 Jul 2023 18:41:02 +0000
Message-ID: <244356.rc1269837472@nixpkgs.nixlore.dev>
In-Reply-To: <244356.patch.533ff8546ba1@nixpkgs.nixlore.dev>
References: <244356@nixpkgs.nixlore.dev> <244356.patch.533ff8546ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244356#discussion_r1269837472
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -102,14 +110,25 @@ let
>          message = "Cannot set more than one password option for user ${n} in ${prefix}";
>        }) users;
>  
> -  makePasswordFile = users: path:
> +  listenerScope = index: "listener-${toString index}";
> +  userCredentialID = prefix: user: credential: "${prefix}-${user}-${credential}";

would prefer to keep user names out of this. numbering them instead is going to be less likely to cause problems for very long user names, weird characters etc
