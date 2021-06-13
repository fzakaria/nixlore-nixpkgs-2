From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprspace: init at 0.1.2
Date: Sun, 13 Jun 2021 07:42:17 +0000
Message-ID: <126640.rc650484772@nixpkgs.nixlore.dev>
In-Reply-To: <126640.rc650468174@nixpkgs.nixlore.dev>
References: <126640@nixpkgs.nixlore.dev> <126640.rc650468174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126640#discussion_r650484772
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hyprspace/default.nix b/pkgs/applications/networking/hyprspace/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +assert stdenv.isDarwin -> iproute2mac != null;
> +
> +buildGoModule rec {
> +  pname = "hyprspace";
> +  version = "0.1.2";
> +
> +  propagatedBuildInputs = lib.optional stdenv.isDarwin iproute2mac;

It depends, if there is an explicit reference, then it will appear.
I just think it needs to be tested once.
If it doesn't appear, then propagatedBuildInputs is the right choice.
