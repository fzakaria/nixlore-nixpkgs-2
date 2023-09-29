From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 1.0.0 -> 1.1.0
Date: Fri, 29 Sep 2023 09:02:45 +0000
Message-ID: <257419.rc1341102969@nixpkgs.nixlore.dev>
In-Reply-To: <257419.patch.6caacd0d8143@nixpkgs.nixlore.dev>
References: <257419@nixpkgs.nixlore.dev> <257419.patch.6caacd0d8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257419#discussion_r1341102969
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -31,48 +32,41 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -    mkdir -p $FAST_UNSTAKE_DOCIFY_DIR
> -    cp -r $FAST_UNSTAKE_DIR/src $FAST_UNSTAKE_DOCIFY_DIR
> -  '';
> -
> -  buildInputs = lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
> +  # NOTE: tests currently fail to compile due to an issue with cargo-auditable
> +  # and resolution of features flags, I think related to this:

```suggestion
  # and resolution of features flags, potentially related to this:
```
