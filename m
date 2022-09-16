From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ninja: reformat expression
Date: Fri, 16 Sep 2022 03:18:01 +0000
Message-ID: <189773.rc972578219@nixpkgs.nixlore.dev>
In-Reply-To: <189773.rc972572965@nixpkgs.nixlore.dev>
References: <189773@nixpkgs.nixlore.dev> <189773.rc972572965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189773#discussion_r972578219
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
> @@ -10,30 +20,50 @@ stdenv.mkDerivation rec {
> [...]
> +    runHook preInstall
> +
>      install -Dm555 -t $out/bin ninja
> -    install -Dm444 misc/bash-completion $out/share/bash-completion/completions/ninja
> -    install -Dm444 misc/zsh-completion $out/share/zsh/site-functions/_ninja
> -  '' + optionalString buildDocs ''
> +    installShellCompletion --name ninja --bash misc/bash-completion
> +    installShellCompletion --name ninja --zsh misc/zsh-completion

Cool! I will commit this.
