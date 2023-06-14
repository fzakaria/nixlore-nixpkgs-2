From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 14 Jun 2023 14:03:21 +0000
Message-ID: <237439.rc1229675687@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1229642066@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1229642066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1229675687
X-GitHub-Login: infinisil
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

Interesting that you're suggesting this here, because that's the exact style me and @piegamesde are going with for NixOS/rfcs#101! Will apply :smile:
