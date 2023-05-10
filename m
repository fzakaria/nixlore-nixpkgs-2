From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gprbuild: fix rpath only when targeting darwin
Date: Wed, 10 May 2023 13:36:04 +0000
Message-ID: <230847.rc1189924113@nixpkgs.nixlore.dev>
In-Reply-To: <230847.patch.9118e20c874c@nixpkgs.nixlore.dev>
References: <230847@nixpkgs.nixlore.dev> <230847.patch.9118e20c874c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230847#discussion_r1189924113
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gprbuild/boot.nix b/pkgs/development/tools/build-managers/gprbuild/boot.nix
> @@ -53,7 +53,11 @@ stdenv.mkDerivation {
>    # introducing a wrapper for it in the future remains TODO.
>    # For the moment this doesn't matter since we have no situation
>    # were gprbuild is used to build something used at build time.
> -  setupHook = ./gpr-project-path-hook.sh;
> +  setupHooks = [
> +    ./gpr-project-path-hook.sh
> +  ] ++ lib.optionals stdenv.targetPlatform.isDarwin [
> +    ./gpr-project-darwin-rpath-hook.sh

Short comment here why this hook is necessary would be nice!
