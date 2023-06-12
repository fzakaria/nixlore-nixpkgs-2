From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 12 Jun 2023 22:51:19 +0000
Message-ID: <237439.rc1227318491@nixpkgs.nixlore.dev>
In-Reply-To: <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1227318491
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -269,6 +269,12 @@ let
>      });
>    };
>  
> +  # Auto-calls packages declared in the named package hierarchy in pkgs/unit
> +  unitPackages = self: super:
> +    lib.mapAttrs (name: file:
> +      self.callPackage file { }
> +    ) (import ./unit-files.nix);

Off-topic: this snippet made me think a lot about how to format things in nixpkgs, especially since it has a function call with long first argument and short last argument. I remember you saying about how to use `flip` in these cases, but actually I think that using `<|` before the last argument would work even better. Yet another reason why I want `<|` in the language …
