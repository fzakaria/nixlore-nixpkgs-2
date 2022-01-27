From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Thu, 27 Jan 2022 13:18:09 +0000
Message-ID: <155149.rc793595776@nixpkgs.nixlore.dev>
In-Reply-To: <155149.rc788288386@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.rc788288386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r793595776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "wg_netmanager-v${version}";
> +    sha256 = "1fbrgn1hnygfy337r52dhrq8h2lzdr0b675ys738ibiwwm6s558z";
> +  };
> +
> +  # related to the Cargo.lock file
> +  cargoSha256 = "0wj6rlj5iyzgx5xxzd4mmza2kiwfnpyi918w7gb03hqppzd2xkrr";
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;

> Perhaps the upstream nix-build system is broken ?:

That is certainly not the case. You are missing the top-level part.

https://github.com/NixOS/nixpkgs/blob/90087b35622f980f6b844e263de12e3aa6f5bc85/pkgs/top-level/all-packages.nix#L4732
