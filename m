From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 10:00:07 +0000
Message-ID: <91279.rc445446631@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445446631
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1507,5 +1507,39 @@ self: super: {
> [...]
> +  # haskell-language-server uses its own fork
> +  hls-ghcide = 
> +    dontCheck (
> +      (self.callPackage (import ../tools/haskell/haskell-language-server/hls-ghcide.nix) { }).override {
> +        # specific versions required
> +        lsp-test = self.lsp-test_0_11_0_2;
> +      }
> +    );

If appropriate, could you report these failed tests (and upper bound problems) upstream, and then link inline to the upstream issues?
