From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux-sessionizer: init at 0.2.0
Date: Mon, 20 Mar 2023 00:52:34 +0000
Message-ID: <221798.rc1141522146@nixpkgs.nixlore.dev>
In-Reply-To: <221798.patch.d80259980587@nixpkgs.nixlore.dev>
References: <221798@nixpkgs.nixlore.dev> <221798.patch.d80259980587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221798#discussion_r1141522146
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-FSh3ww5KpktNSvqB3kcIaTxNHypwsVTHze0mgBtuJQE=";
> +    };
> +
> +  cargoSha256 = "sha256-VMdXlBRzM+p7EsU3Wh9Lpg4V1KACX4DUNTh4ARlDwOc=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];

to fix build on Darwin:
```suggestion
  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
```
