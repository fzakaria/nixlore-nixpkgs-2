From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Sun, 27 Feb 2022 12:05:14 +0000
Message-ID: <162007.rc815429965@nixpkgs.nixlore.dev>
In-Reply-To: <162007.rc815398459@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.rc815398459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r815429965
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "sanctity";
> +  version = "0.7.3";
> +
> +  src = fetchGit {
> +    url = "https://codeberg.org/papojari/sanctity.git";
> +    ref = "refs/tags/v0.7.3";
> +  };

Not that hash (the one specifying the commit), but the one verifying the content. The role is similar to `cargoSha256` . 
An example of how to use fetchgit would be `pkgs/applications/audio/ardour/default.nix`
