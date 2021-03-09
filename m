From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskell-language-server: 0.9.0 -> 1.0.0
Date: Tue, 09 Mar 2021 02:42:11 +0000
Message-ID: <115465.rc589898263@nixpkgs.nixlore.dev>
In-Reply-To: <115465.patch.3c81fd41eec6@nixpkgs.nixlore.dev>
References: <115465@nixpkgs.nixlore.dev> <115465.patch.3c81fd41eec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115465#discussion_r589898263
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1413,18 +1413,20 @@ self: super: {
> [...]
> +  lsp-test = doDistribute (dontCheck self.lsp-test_0_13_0_0);
>  
> -  # 2021-02-08: Overrides because nightly is to old for hls 0.9.0
> -  lsp-test = doDistribute (dontCheck self.lsp-test_0_11_0_7);
> -  haskell-lsp = doDistribute self.haskell-lsp_0_23_0_0;
> -  haskell-lsp-types = doDistribute self.haskell-lsp-types_0_23_0_0;
> +  # 2021-03:09: Golden tests seem to be missing in hackage release
> +  hls-tactics-plugin = dontCheck super.hls-tactics-plugin;

Is there an issue upstream you could link to here as well?  It would be nice to track when we can remove this.

```suggestion
  # 2021-03-09: Golden tests seem to be missing in hackage release
  hls-tactics-plugin = dontCheck super.hls-tactics-plugin;
```
