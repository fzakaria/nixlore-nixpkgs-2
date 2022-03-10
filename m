From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feroxbuster: init at 2.6.1
Date: Thu, 10 Mar 2022 03:20:44 +0000
Message-ID: <163518.rc823300079@nixpkgs.nixlore.dev>
In-Reply-To: <163518.patch.ed99c5e04633@nixpkgs.nixlore.dev>
References: <163518@nixpkgs.nixlore.dev> <163518.patch.ed99c5e04633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163518#discussion_r823300079
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-RY9bFuALRaVXDrC0eIx0inPjRqNpRKNZf3mCrKIdGL8=";
> +  };
> +
> +  cargoSha256 = "sha256-0Zawlx/lhF7K8nOsHYKO84pnctVMpm3RfnAFCOltOqE=";
> +
> +  nativeBuildInputs = [
> +    perl

Likely this is only needed for the vendored openssl. 

Adding `pkg-config`, `openssl` as inputs and setting `OPENSSL_NO_VENDOR` should work.
