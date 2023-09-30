From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feat/tuxmux
Date: Sat, 30 Sep 2023 01:55:46 +0000
Message-ID: <258125.rc1341879210@nixpkgs.nixlore.dev>
In-Reply-To: <258125.patch.832928dff065@nixpkgs.nixlore.dev>
References: <258125@nixpkgs.nixlore.dev> <258125.patch.832928dff065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258125#discussion_r1341879210
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxmux/package.nix b/pkgs/by-name/tu/tuxmux/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  cargoSha256 = "sha256-MlLTaN+KMeF0A1hh0oujLYWqjwrbmoNzoRoXjeCUf7I=";
> +
> +  buildInputs = [ openssl ] ++ (lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ]);
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +
> +  postInstall = ''
> +    installShellCompletion $releaseDir/../completions/tm.{bash,fish}

Mental note to myself: call rust-maintainers to document this variable.
