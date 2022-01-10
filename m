From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keycloak: 15.1.0 -> 16.1.0 + module improvements
Date: Mon, 10 Jan 2022 15:05:13 +0000
Message-ID: <154193.rc781272280@nixpkgs.nixlore.dev>
In-Reply-To: <154193.patch.97a0cf62f098@nixpkgs.nixlore.dev>
References: <154193@nixpkgs.nixlore.dev> <154193.patch.97a0cf62f098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154193#discussion_r781272280
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -1,14 +1,16 @@
>  { config, options, pkgs, lib, ... }:
>  
> +with lib;

While I agree that it makes the module a bit more readable, `with` has [issues](https://nix.dev/anti-patterns/language#with-attrset-expression), which is why it was left out to begin with. Please use `inherit` instead.

Also, please remove all instances of `builtins.` as well, to keep the style consistent throughout the module.
