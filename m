From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 10:02:22 +0000
Message-ID: <91279.rc445447803@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445447803
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1507,5 +1507,39 @@ self: super: {
> [...]
> +  # Tests disabled: there is an issue with Cabal 3
> +  #   -> it builds in `./dist` while it needs `./dist-newstyle` for the tests
> +  lsp-test_0_11_0_2 = dontCheck super.lsp-test_0_11_0_2;
> +
> +  # haskell-language-server uses its own fork
> +  hls-ghcide = 
> +    dontCheck (
> +      (self.callPackage (import ../tools/haskell/haskell-language-server/hls-ghcide.nix) { }).override {

I think this `callPackage` should go into `non-hackage-packages.nix` (although the `dontCheck` and `lsp-test` can probably be left here in this file).
