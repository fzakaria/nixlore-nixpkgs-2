From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Mon, 16 Aug 2021 06:04:52 +0000
Message-ID: <113713.rc689258717@nixpkgs.nixlore.dev>
In-Reply-To: <113713.rc689135647@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev> <113713.rc689135647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#discussion_r689258717
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -6,37 +6,32 @@
> [...]
> -    "steamPackages"
> -    "ut2004Packages"
> -    "zeroadPackages"
> -  ];
> +  packageOverrides = super: with super; lib.mapAttrs (_: set: recurseIntoAttrs set) {
> +    inherit (super)
> +      apacheHttpdPackages
> +      atomPackages

That's not valid syntax, I tried.
