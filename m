From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 09:17:37 +0000
Message-ID: <251687.rc1434875325@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1434837104@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1434837104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434875325
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,214 @@
> [...]
> +      users.groups.cryptpad = {};
> +
> +      systemd.services.cryptpad = {
> +        description = "Cryptpad service";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "networking.target" ];
> +        serviceConfig = {
> +          User = "cryptpad";

When I did the Guacamole NixOS module, I've been advised to use `dynamicUser`. I didn't know about it yet.

Find the example file here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/guacamole-server.nix

No system user is being created. A good explanation here: https://unix.stackexchange.com/a/635036
