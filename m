From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.65.2 -> 0.66.1, pin nodejs to 16_x
Date: Tue, 06 Sep 2022 12:19:52 +0000
Message-ID: <189868.rc963634375@nixpkgs.nixlore.dev>
In-Reply-To: <189868.rc963582026@nixpkgs.nixlore.dev>
References: <189868@nixpkgs.nixlore.dev> <189868.rc963582026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189868#discussion_r963634375
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23041,7 +23041,12 @@ with pkgs;
> [...]
>  
> -  outline = callPackage ../servers/web-apps/outline { };
> +  outline = callPackage ../servers/web-apps/outline (
> +  let overrides = (super: {
> +    yarn2nix-moretea = yarn2nix-moretea.override { inherit (super) nodejs yarn; };
> +    yarn = yarn.override { inherit (super) nodejs; };
> +    nodejs = nodejs-16_x;
> +  }) overrides; in overrides);

However, `lib.fix` really does pretty much the same thing I did, yeah)
