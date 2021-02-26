From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Fri, 26 Feb 2021 17:55:06 +0000
Message-ID: <106063.rc583816337@nixpkgs.nixlore.dev>
In-Reply-To: <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev> <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r583816337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  eth2specs_unsafe = fetchFromGitHub {
> +    owner = "sigp";
> +    repo = "unsafe-eth2-deposit-contract";
> +    # NOTE: the version of the unsafe contract lags the main tag, but the v0.9.2.1 code is compatible
> +    # with the unmodified v0.12.1 contract. See `common/deposit_contract/build.rs` for details.
> +    rev = "v0.9.2.1";
> +    sha256 = "151ahdj5114xb5hbhzsx5rx4yyry832hhm0bkx36s2np3r8v883q";
> +  };

This should be moved into a let in.
