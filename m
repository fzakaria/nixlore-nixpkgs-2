From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.datafusion: init at 0.4.0
Date: Fri, 31 Dec 2021 00:13:18 +0000
Message-ID: <152763.rc776896152@nixpkgs.nixlore.dev>
In-Reply-To: <152763.rc776894337@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev> <152763.rc776894337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763#discussion_r776896152
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
> +  propagatedBuildInputs = [ numpy pandas pyarrow ];
> +
> +  checkInputs = [ pytest ];

I already tried this, it doesn't work unfortunately.
