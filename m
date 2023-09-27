From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turso-cli: 0.82.0 -> 0.85.3
Date: Wed, 27 Sep 2023 21:58:56 +0000
Message-ID: <257627.rc1339267969@nixpkgs.nixlore.dev>
In-Reply-To: <257627.rc1339228065@nixpkgs.nixlore.dev>
References: <257627@nixpkgs.nixlore.dev> <257627.rc1339228065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257627#discussion_r1339267969
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
> @@ -1,27 +1,35 @@
> [...]
> +  vendorHash = "sha256-OiLb+aLZfTLtxNWBJYyyrFXBGbsGKS5rjP+P6RQ94wE=";
> +
> +  # Build with production code
> +  tags = ["prod"];
> +  # Include version for `turso --version` reporting
> +  preBuild = ''
> +    echo "v${version} (nix build)" > internal/cmd/version.txt
> +  '';

The production code uses `go:embed` to inject the content of a file as string in build time, I think it fails if the file is not there.
