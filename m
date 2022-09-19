From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: allow not passing a FOD hash
Date: Mon, 19 Sep 2022 05:26:52 +0000
Message-ID: <190925.rc973871681@nixpkgs.nixlore.dev>
In-Reply-To: <190925.patch.c37add40901f@nixpkgs.nixlore.dev>
References: <190925@nixpkgs.nixlore.dev> <190925.patch.c37add40901f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190925#discussion_r973871681
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -52,8 +52,6 @@
>  , buildAndTestSubdir ? null
>  , ... } @ args:
>  
> -assert cargoVendorDir == null && cargoLock == null -> !(args ? cargoSha256) && !(args ? cargoHash)
> -  -> throw "cargoSha256, cargoHash, cargoVendorDir, or cargoLock must be set";

> This PR fixes a few problems ...
>
> Previously cargoHash/cargoSha256 would be required arguments, if both were unset buildRustPackage would throw an error and the user would have to set either to an empty string/lib.fakeHash. 

I don't agree that this is a problem. I think the throw is correct and is useful.

> This allows you to write an expression that "prefetches" the hashes with less boilerplate, which is always nice.

I don't see that there is any actual benefit from this.

I do agree that `cargoHash = "";` should work, currently only `cargoSha256 = "";` does.
