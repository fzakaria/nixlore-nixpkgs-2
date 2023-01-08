From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Sun, 08 Jan 2023 22:51:46 +0000
Message-ID: <208712.rc1064215416@nixpkgs.nixlore.dev>
In-Reply-To: <208712.patch.31e3844aea65@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.patch.31e3844aea65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1064215416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cloudlog/default.nix b/pkgs/applications/radio/cloudlog/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-IepCeV/mYy/GEzRTXf67LYQQaN5Rj5Z77KaF2l30r60=";
> +  };
> +
> +  installPhase = ''
> +    mkdir $out/
> +    cp -R ./* $out
> +  '';

We can convert the derivation to stdenvNoCC or better only fetchFromGitHub since we are just copying files around.
