From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Mon, 24 May 2021 06:28:26 +0000
Message-ID: <124042.rc637717914@nixpkgs.nixlore.dev>
In-Reply-To: <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r637717914
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts-patcher/default.nix b/pkgs/data/fonts/nerdfonts-patcher/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # The fork mentioned in the issue could be used, but I don't know how updated it is and will be.
> +  src = fetchFromGitHub {
> +    owner = "ryanoasis";
> +    repo = "nerd-fonts";
> +    rev = version;
> +    sha256 = "sha256-j0cLZHOLyoItdvLOQVQVurY3ARtndv0FZTynaYJPR9E=";
> +  };
> +

You have to specify all dependencies of this package in buildInputs. In your case fontforge ... python itself is covered already in buildPythonApplication.
