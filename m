From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc-cli: fix `installPhase`
Date: Fri, 29 Jul 2022 12:13:56 +0000
Message-ID: <183398.rc933178101@nixpkgs.nixlore.dev>
In-Reply-To: <183398.rc933161753@nixpkgs.nixlore.dev>
References: <183398@nixpkgs.nixlore.dev> <183398.rc933161753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183398#discussion_r933178101
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/hedgedoc-cli/default.nix b/pkgs/tools/admin/hedgedoc-cli/default.nix
> @@ -14,16 +14,16 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
>    installPhase = ''
>      runHook preInstall
> -    install -Dm0755 -t $out/bin $src/bin/codimd
> -    ln -s $out/bin/codimd $out/bin/hedgedoc-cli
> +    makeWrapper $src/bin/codimd $out/bin/codimd \
> +      --prefix PATH : ${lib.makeBinPath [ jq wget curl ]}

But then...

```
$ nix shell .#hedgedoc-cli                                                                                                                                                                                                                                                                                                                                                          
error: builder for '/nix/store/hi3w5xdppax8ql2h8gcrrmgrnn2m6x6h-hedgedoc-cli-1.0.drv' failed with exit code 1;
       last 10 log lines:
       > installing
       >
       > Builder called die: Cannot wrap '/nix/store/6ryw05pxfh69in3dp8vapw1vlg358ygf-hedgedoc-cli-1.0/bin/codimd' because it is not an executable file
       > Backtrace:
       > 7 assertExecutable /nix/store/jk1bi0mby6ninq6c966k676kznsc4fb2-hook/nix-support/setup-hook
       > 213 wrapProgramShell /nix/store/jk1bi0mby6ninq6c966k676kznsc4fb2-hook/nix-support/setup-hook
       > 208 wrapProgram /nix/store/jk1bi0mby6ninq6c966k676kznsc4fb2-hook/nix-support/setup-hook
       > 1389 genericBuild /nix/store/43215b010yhnvpmr169abg324zq1l0sr-stdenv-linux/setup
       > 2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
       >
       For full logs, run 'nix log /nix/store/hi3w5xdppax8ql2h8gcrrmgrnn2m6x6h-hedgedoc-cli-1.0.drv'.
 ```
