From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Sat, 10 Apr 2021 14:03:35 +0000
Message-ID: <119038.rc611048955@nixpkgs.nixlore.dev>
In-Reply-To: <119038.patch.02b42cf7b4fb@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev> <119038.patch.02b42cf7b4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r611048955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +        done
> +      '';
> +    };
> +in stdenv.mkDerivation rec {
> +  inherit (common) pname version src jdk grpc gradle;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ gradle ];

If gradle is executed on the build machine it needs to go to nativeBuildInputs.
