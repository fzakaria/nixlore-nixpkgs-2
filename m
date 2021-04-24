From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 22:49:52 +0000
Message-ID: <119719.rc619719547@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619719547
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +
> +    seafilePackage = mkOption {
> +      type = types.package;
> +      description = "Which package to use for the seafile server.";
> +      default = pkgs.seafile-server;
> +    };
> +
> +    seahubSecretKeyFile = mkOption {

I honestly see no reason to make this a user-facing configuration.
In my packaging attempts I took the approach [of having it being generated automatically at first start and then stored in seafile's state directory](https://git.orlives.de/schmittlauch/nixos-seafile-overlay/src/branch/mainline/mod-seafile-server.nix#L308). That takes the responsibility of caring for the correct format from the user.
