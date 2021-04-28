From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Add enable option
Date: Wed, 28 Apr 2021 08:13:12 +0000
Message-ID: <120565.rc621922475@nixpkgs.nixlore.dev>
In-Reply-To: <120565.patch.cc3f2432d0d0@nixpkgs.nixlore.dev>
References: <120565@nixpkgs.nixlore.dev> <120565.patch.cc3f2432d0d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120565#discussion_r621922475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/without-nix.nix b/nixos/tests/without-nix.nix
> @@ -0,0 +1,37 @@
> [...]
> +      (self: super: {
> +        nix = throw "don't want to use this";
> +      })
> +    ];
> +  };
> +in
> +
> +with import ../lib/testing-python.nix { inherit system pkgs; };

I don't think `pkgs` makes it all the way into the NixOS config, similar to https://github.com/NixOS/nixpkgs/issues/55798.

If it does, you could prove this important test assumption by adding another attribute in your overlay and adding an assertion about it in the NixOS config.
