From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca
Date: Thu, 19 Nov 2020 15:03:48 +0000
Message-ID: <97225.rc526956954@nixpkgs.nixlore.dev>
In-Reply-To: <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev> <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225#discussion_r526956954
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,76 @@
> [...]
> +      };
> +      passwordFile = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";
> +        description =
> +          "Path to file containing password of your first provisioner.";
> +      };
> +      user = lib.mkOption {

This should be named `provisioner` as it would confuse people in two ways:

1. The official docs refers to the option as "provisioner"
2. The `user` option is commonly used throughout NixOS to refer to UNIX users
