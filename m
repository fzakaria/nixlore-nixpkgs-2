From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Tue, 25 Aug 2020 18:23:20 +0000
Message-ID: <95536.c680193966@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-680193966
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 that's actually still incorrect & also very unfriendly (not very developer ergonomic) to boot!
> Here is the example @Infinisil linked from my blog post
>
> ```nix
> let nixpkgs = import <nixpkgs> {};
> in
> with nixpkgs;
> with stdenv;
> with stdenv.lib;
> mkShell {
>   name = "example-shell";
>   buildInputs = [];
>   TEST="${chromium}";
> }
> ```
>
> Ideally, the closure should only be what is required by **chromium**
> Using @Infinisil changes (or my other recommended approach mentioned on the blog post) gives a closure of ~200 packages.
>
> ```shell
> $ nix-store -qR $(nix-build --no-out-link -I nixpkgs=/home/fmzakari/code/github.com/NixOS/nixpkgs shell.nix -A inputDerivation)  | wc -l
> 
> > 218
> ```
>
> If however I run your sample, I get **1656** packages
> (btw I could not get `nix eval` to work; I had to use `nix repl`)
>
> ```shell
> $ nix repl
> nix-repl> chromium = (import ./shell.nix).drvPath
> nix-repl> :p chromium
> "/nix/store/2vfizyrcd0i6f9x6faz5j7grq255bxrx-example-shell.drv"
> 
> $ nix-store -qR /nix/store/2vfizyrcd0i6f9x6faz5j7grq255bxrx-example-shell.drv  | wc -l
> 1656
> ```
Yes. The drv file seems to capture more dependencies than `inputDerivation` which makes me wonder if `inputDerivation` not misses dependencies. The `nix eval` example uses `nixUnstable` flags. In nix stable I think you need to drop `--raw --impure --expr`.
