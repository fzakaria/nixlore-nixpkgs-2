From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 09:14:34 +0000
Message-ID: <251687.rc1434872816@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1434837104@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1434837104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434872816
X-GitHub-Login: michaelshmitty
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

I think I don't know about that yet, can you explain the use case with regard to the system users?
