From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turso-cli: 0.82.0 -> 0.85.3
Date: Wed, 27 Sep 2023 21:16:47 +0000
Message-ID: <257627.rc1339228065@nixpkgs.nixlore.dev>
In-Reply-To: <257627.patch.5492b7e17df1@nixpkgs.nixlore.dev>
References: <257627@nixpkgs.nixlore.dev> <257627.patch.5492b7e17df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257627#discussion_r1339228065
X-GitHub-Login: kashw2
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

Are we able to use `ldFlags` here?

Either by calling `ldFlags` directly and applying them or using the `preBuild` to do so similar to how it's done in [grype](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/grype/default.nix) or [syft](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/syft/default.nix)?

We're probably fine to use just the regular binary distribution version.
