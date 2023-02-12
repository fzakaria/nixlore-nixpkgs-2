From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Sun, 12 Feb 2023 18:58:48 +0000
Message-ID: <215170.rc1103858627@nixpkgs.nixlore.dev>
In-Reply-To: <215170.rc1102096900@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.rc1102096900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1103858627
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fesch";
> +    repo = "Structorizer.Desktop";
> +    rev = version;
> +    hash = "sha256-rGyeOcGm6uBplgTjMIOy/xRekfHacwDy9kkMigmRSdk=";
> +  };
> +
> +  nativeBuildInputs = [ jdk11 makeWrapper copyDesktopItems ];

https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies-overview agrees with you so I guess `strictDeps = true` might not do what I think it does or it doesn't catch it. I'm putting the jdk into `buildInputs` too. If it's just in there, the build fails.
