From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keycloak: 15.1.0 -> 16.1.0 + module improvements
Date: Mon, 10 Jan 2022 15:01:44 +0000
Message-ID: <154193.rc781269243@nixpkgs.nixlore.dev>
In-Reply-To: <154193.patch.97a0cf62f098@nixpkgs.nixlore.dev>
References: <154193@nixpkgs.nixlore.dev> <154193.patch.97a0cf62f098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154193#discussion_r781269243
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -55,7 +55,7 @@ in
>  
>      frontendUrl = lib.mkOption {
>        type = lib.types.str;
> -      apply = x: if lib.hasSuffix "/" x then x else x + "/";
> +      apply = x: if x == "" then x else if lib.hasSuffix "/" x then x else x + "/";

Please break this up into multiple lines.
