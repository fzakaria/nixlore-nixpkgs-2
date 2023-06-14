From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 14 Jun 2023 13:41:26 +0000
Message-ID: <237439.rc1229642066@nixpkgs.nixlore.dev>
In-Reply-To: <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1229642066
X-GitHub-Login: roberth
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

```suggestion
  unitPackages = self: super:
    lib.mapAttrs
      (name: file: self.callPackage file { })
      (import ./unit-files.nix);
```

Motivation: arguments to the same curried function have the same indentation.
