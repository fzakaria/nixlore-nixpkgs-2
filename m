From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Tue, 27 Jul 2021 12:37:59 +0000
Message-ID: <116578.rc677407455@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc677081062@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc677081062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r677407455
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,112 @@
> [...]
> +    };
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = defaultUser;
> +      description = ''
> +        Node-RED will be run under this user (user will be created if it doesn't exist.
> +        This can be your user name).

Typical NixOS options would say something like `User under which Node-RED runs.` and you should probably follow that convention. I'll additionally note that I do not like the "This can be your user name" comment as this leads to the bad practice of users running system services as non system users.

I think all the NixOS `user` and `group` options should be updated to say something like:
```
User under which ____ runs. If left as the default value this user will automatically be created
on system activation, otherwise the sysadmin is responsible for ensuring the user exists.
```
... but that is probably best left for a separate PR :smile:
