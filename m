From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turso-cli: 0.82.0 -> 0.85.3
Date: Thu, 28 Sep 2023 22:22:44 +0000
Message-ID: <257627.rc1340716635@nixpkgs.nixlore.dev>
In-Reply-To: <257627.rc1339228065@nixpkgs.nixlore.dev>
References: <257627@nixpkgs.nixlore.dev> <257627.rc1339228065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257627#discussion_r1340716635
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

Ok, happy to go ahead with this for the time being then. Only thing I'd suggest is having the `turso --version` output just either `v${version}` or `${version}` instead of `v${version} (nix build)`
