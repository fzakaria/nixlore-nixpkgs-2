From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca
Date: Thu, 19 Nov 2020 14:51:51 +0000
Message-ID: <97225.rc526947175@nixpkgs.nixlore.dev>
In-Reply-To: <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev> <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225#discussion_r526947175
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,76 @@
> [...]
> +      };
> +      port = lib.mkOption {
> +        type = lib.types.int;
> +        default = 9075;
> +        description = "Port to listen on.";
> +      };
> +      passwordFile = lib.mkOption {
> +        type = lib.types.str;

`lib.types.path` is preferred for filesystem paths. https://nixos.org/manual/nixos/stable/index.html#sec-option-types-basic
