From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Fri, 01 Apr 2022 15:59:55 +0000
Message-ID: <166537.rc840724192@nixpkgs.nixlore.dev>
In-Reply-To: <166537.patch.2d7d3692c125@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.patch.2d7d3692c125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840724192
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -1,17 +1,62 @@
> [...]
>  
>    graalvm11-ce = mkGraal rec {
> -    version = "22.0.0.2";
> +    config = {
> +      x86_64-darwin = {
> +        arch = "darwin-amd64";
> +        products = commonProducts ++ [ "python-installable-svm" ];
> +        version = graalvm11-ce-release-version;

Maybe we can pass this as a parameter on `mkGraal`, and if someone overrides it in the config we them use this version.

This way, we don't need to explicitly pass the version for every other platform (just `aarch64-linux`).
