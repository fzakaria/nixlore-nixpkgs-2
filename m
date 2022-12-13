From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srvc: 0.8.0 -> 0.9.0
Date: Tue, 13 Dec 2022 02:29:45 +0000
Message-ID: <205861.rc1046599737@nixpkgs.nixlore.dev>
In-Reply-To: <205861.patch.6f4d63b20543@nixpkgs.nixlore.dev>
References: <205861@nixpkgs.nixlore.dev> <205861.patch.6f4d63b20543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205861#discussion_r1046599737
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/srvc/default.nix b/pkgs/applications/version-management/srvc/default.nix
> @@ -1,26 +1,27 @@
> [...]
>  
> -  cargoSha256 = "sha256-nJM7/w4awbCZQysUOSTO6bfsBXO3agJRdp1RyRZhtUY=";
> +  cargoSha256 = "sha256-KxwBF5t8lcaH8ZD4SorIBiq7p6r9LGHfEOyNXtB9HJw=";
>  
> -  # remove timeouts in tests to make them less flaky
> -  patches = [ ./tests-no-timeout.patch ];
> +  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
> +  nativeBuildInputs = [ webfs ];

Looks like this is only used in tests, please correct me if I'm wrong
```suggestion

  checkInputs = [ webfs ];
```
