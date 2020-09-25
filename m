From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Fri, 25 Sep 2020 19:24:52 +0000
Message-ID: <98785.rc495187955@nixpkgs.nixlore.dev>
In-Reply-To: <98785.patch.5bafcbf7c184@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev> <98785.patch.5bafcbf7c184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#discussion_r495187955
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -1,37 +1,52 @@
> [...]
> +    owner = "mozilla";
> +    repo = "nixpkgs-mozilla";
> +    rev = "efda5b357451dbb0431f983cca679ae3cd9b9829";
> +    sha256 = "11wqrg86g3qva67vnk81ynvqyfj0zxk83cbrf0p9hsvxiwxs8469";
> +  };
> +  mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" { };
> +  rustWasm = (mozilla.rustChannelOf { date = "2020-09-17"; channel = "nightly"; }).rust.override {
> +    targets = [ "wasm32-unknown-unknown" ];

I don't know how to go about doing this without using the mozilla overlay. We need to have a rustc that supports both the host target and wasm32. The builtin nix rust support seems to only support defining one target environment
