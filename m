From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: leverage systemd credentials
Date: Fri, 21 Jul 2023 06:54:00 +0000
Message-ID: <244356.rc1270291210@nixpkgs.nixlore.dev>
In-Reply-To: <244356.rc1269837472@nixpkgs.nixlore.dev>
References: <244356@nixpkgs.nixlore.dev> <244356.rc1269837472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244356#discussion_r1270291210
X-GitHub-Login: datafoo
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

Good point. I numbered the listeners because it is a list but the users is an attribute set so how do turn a user into a number?
