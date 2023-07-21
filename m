From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: leverage systemd credentials
Date: Fri, 21 Jul 2023 13:33:19 +0000
Message-ID: <244356.rc1270682950@nixpkgs.nixlore.dev>
In-Reply-To: <244356.rc1269837472@nixpkgs.nixlore.dev>
References: <244356@nixpkgs.nixlore.dev> <244356.rc1269837472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244356#discussion_r1270682950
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

probably easiest in a two-stage process, first `mapToList` to get name/credential pairs and then imap0 that list to generate the numbers. at that point we could probably also get rid of the `filterAttrs`ing that's currently done and roll the entire generation into a single function instead?
