From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Fri, 26 Jun 2020 07:16:52 +0000
Message-ID: <91279.rc446009665@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r446009665
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1507,5 +1507,45 @@ self: super: {
> [...]
> +
> +  # haskell-language-server uses its own fork
> +  # Test disabled: it seems to freeze (is it just that it takes a long time ?)
> +  hls-ghcide = 
> +    dontCheck (
> +      super.hls-ghcide.override {
> +        # specific versions required
> +        lsp-test = self.lsp-test_0_11_0_2;

Have you confirmed that the dependency override is needed even after disabling tests?
