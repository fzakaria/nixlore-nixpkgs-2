From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 1.0.0 -> 1.1.0
Date: Fri, 29 Sep 2023 09:00:42 +0000
Message-ID: <257419.rc1341100977@nixpkgs.nixlore.dev>
In-Reply-To: <257419.patch.6caacd0d8143@nixpkgs.nixlore.dev>
References: <257419@nixpkgs.nixlore.dev> <257419.patch.6caacd0d8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257419#discussion_r1341100977
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -31,48 +32,41 @@ rustPlatform.buildRustPackage rec {
>      '';
>    };
>  
> +  preBuild = ''
> +    export SUBSTRATE_CLI_GIT_COMMIT_HASH=$(cat .git_commit)

Bash has built-in support for this: https://www.gnu.org/software/bash/manual/html_node/Command-Substitution.html
```suggestion
    export SUBSTRATE_CLI_GIT_COMMIT_HASH=$(< .git_commit)
```
