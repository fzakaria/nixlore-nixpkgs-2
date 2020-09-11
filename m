From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 09:31:32 +0000
Message-ID: <97744.rc486910383@nixpkgs.nixlore.dev>
In-Reply-To: <97744.patch.5175a8947d87@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev> <97744.patch.5175a8947d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744#discussion_r486910383
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1470,10 +1470,14 @@ self: super: {
>    pandoc-types = self.pandoc-types_1_21;
>    rfc5051 = self.rfc5051_0_2;
>  
> +  stylish-haskell = appendPatch super.stylish-haskell (pkgs.fetchpatch {
> +    url = "https://github.com/jaspervdj/stylish-haskell/commit/9550aa1cd177aa6fe271d075177109d66a79e67f.patch";
> +    sha256 = "159jr80k40hdq5gpqfjknqx6vj2licx1l0f57l5r3k4264lnxjdb";
> +  });

Could you add a comment in the code here why this patch is needed, link to an upstream PR that contains this commit (if it exists), and maybe add when you think this patch will be able to be removed?
