From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Mon, 29 Aug 2022 17:03:00 +0000
Message-ID: <185503.rc957582969@nixpkgs.nixlore.dev>
In-Reply-To: <185503.rc957502189@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.rc957502189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r957582969
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  # The following logic provides the Web3signer to avoid a network download in
> +  # https://github.com/sigp/lighthouse/blob/stable/testing/web3signer_tests/build.rs
> +  LIGHTHOUSE_WEB3SIGNER_VERSION = "22.8.0"; # `tag_name` from https://api.github.com/repos/ConsenSys/web3signer/releases/latest
> +  web3signer_file = fetchurl {
> +    url = "https://artifacts.consensys.net/public/web3signer/raw/names/web3signer.zip/versions/${LIGHTHOUSE_WEB3SIGNER_VERSION}/web3signer-${LIGHTHOUSE_WEB3SIGNER_VERSION}.zip";
> +    sha256 = "sha256-4Fjx8iZEqAzym8EAT8L5TI7aT1I/1IhNURHiX1MADPE=";
> +  };

If the file is not present, `build.rs` will attempt to download it. If the download fails, the build breaks. I was able to overcome this by simply adding `"--exclude" "web3signer_tests"` to `cargoBuildFlags`.
