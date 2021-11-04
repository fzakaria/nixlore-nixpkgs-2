From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mosquitto: restore checkPasswords=false from old module, add module doc chapter
Date: Thu, 04 Nov 2021 20:51:38 +0000
Message-ID: <142765.rc743194380@nixpkgs.nixlore.dev>
In-Reply-To: <142765.rc743192285@nixpkgs.nixlore.dev>
References: <142765@nixpkgs.nixlore.dev> <142765.rc743192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142765#discussion_r743194380
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -257,18 +257,28 @@ let
> [...]
> +        example = { john = { password = "123456"; acl = [ "readwrite john/#" ]; }; };
>          description = ''
>            A set of users and their passwords and ACLs.
>          '';
>          default = {};
>        };
>  
> +      omitPasswordAuth = mkOption {

`allowAnonymous` in the old config lost its special treatment and is now `settings.allow_anonymous`. this one does something different, it's roughly equivalent to `! checkPasswords` in the old module and has a new name because the default is now different (and arguably more in line with what people expect)
