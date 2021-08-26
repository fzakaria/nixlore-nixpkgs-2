From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwhich: patch dependency to avoid panics
Date: Thu, 26 Aug 2021 15:20:01 +0000
Message-ID: <135804.rc696734634@nixpkgs.nixlore.dev>
In-Reply-To: <135804.rc696731750@nixpkgs.nixlore.dev>
References: <135804@nixpkgs.nixlore.dev> <135804.rc696731750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135804#discussion_r696734634
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bandwhich/default.nix b/pkgs/tools/networking/bandwhich/default.nix
> @@ -11,13 +11,21 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    # 10 passed; 47 failed https://hydra.nixos.org/build/148943783/nixlog/1
>    doCheck = !stdenv.isDarwin;
>  
> +  # FIXME: remove when the linked-hash-map dependency is bumped upstream
> +  cargoPatches = [
> +    (fetchpatch {
> +      url = "https://github.com/imsnif/bandwhich/pull/222.patch";

Done!
