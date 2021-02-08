From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.haskell-language-server: 0.8.0 -> 0.9.0
Date: Mon, 08 Feb 2021 15:53:22 +0000
Message-ID: <112409.rc572157558@nixpkgs.nixlore.dev>
In-Reply-To: <112409.patch.d0609bd658cb@nixpkgs.nixlore.dev>
References: <112409@nixpkgs.nixlore.dev> <112409.patch.d0609bd658cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112409#discussion_r572157558
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1410,10 +1410,14 @@ self: super: {
> [...]
> +  # 2021-02-08: Jailbreaking because of
> +  # https://github.com/haskell/haskell-language-server/issues/1329
> +  hls-tactics-plugin = doJailbreak super.hls-tactics-plugin;
> +
> +  # 2021-02-08: Overrides because nightly is to old for hls 0.9.0
> +  lsp-test = doDistribute (dontCheck self.lsp-test_0_11_0_7);
> +  haskell-lsp = doDistribute self.haskell-lsp_0_23_0_0;
> +  haskell-lsp-types = doDistribute self.haskell-lsp-types_0_23_0_0;

I'm surprised these get marked as `hydraPlatforms = none;`.  Do you have any idea why this would be happening?
