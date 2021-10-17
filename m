From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: 0.3.2 -> 0.3.6
Date: Sun, 17 Oct 2021 19:32:16 +0000
Message-ID: <141787.rc730464669@nixpkgs.nixlore.dev>
In-Reply-To: <141787.patch.39b8cfebeda1@nixpkgs.nixlore.dev>
References: <141787@nixpkgs.nixlore.dev> <141787.patch.39b8cfebeda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141787#discussion_r730464669
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -44,14 +39,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    # Tests require path to git.
> +    export RUST_BACKTRACE=1
>      export PATH_TO_GIT=${git}/bin/git
> +    export GIT_EXEC_PATH=$(${git}/bin/git --exec-path)
>    '';
>  
> -  meta = with lib; {
> +  meta = {

`with lib;` is idiomatic here, please leave it.
