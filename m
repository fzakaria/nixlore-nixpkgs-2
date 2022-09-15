From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: allow not passing a FOD hash
Date: Thu, 15 Sep 2022 20:40:28 +0000
Message-ID: <190925.rc972401906@nixpkgs.nixlore.dev>
In-Reply-To: <190925.rc972336679@nixpkgs.nixlore.dev>
References: <190925@nixpkgs.nixlore.dev> <190925.rc972336679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190925#discussion_r972401906
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -30,7 +30,9 @@ in
>  let hash_ =
>    if args ? hash then { outputHashAlgo = null; outputHash = args.hash; }
>    else if args ? sha256 then { outputHashAlgo = "sha256"; outputHash = args.sha256; }
> -  else throw "fetchCargoTarball requires a hash for ${name}";
> +  # Prints 'warning: empty hash found, assuming <lib.fakeHash>', generates the FOD hash, and exits afterwards.
> +  # This is useful because it allows you to generate the output hash without any boilerplate.

I've updated the manual, let me know what you think.
