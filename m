From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 11:33:22 +0000
Message-ID: <251687.rc1434981828@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1434837104@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1434837104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434981828
X-GitHub-Login: martinetd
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

Unfortunately:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/systemd-confinement.nix#L151

We could also make it use dynamicUser unless confinement is set in which case we'd create a user, but that's a bit of a hassle
