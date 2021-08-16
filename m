From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Mon, 16 Aug 2021 13:45:05 +0000
Message-ID: <133655.rc689550929@nixpkgs.nixlore.dev>
In-Reply-To: <133655.rc689393568@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.rc689393568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689550929
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rustc-demangle/default.nix b/pkgs/development/libraries/rustc-demangle/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-elxclyuLmr3N66s+pR4/6OU98k1oXI2wKVJtzWPY8FI=";
> +  };
> +
> +  cargoPatches = [
> +    # a patch file to add/update Cargo.lock in the source code
> +    ./add-Cargo.lock.patch

Even if it is common, writing down (or linking to) how it's done is still very beneficial for contributors.

For example, as existing maintainer of `hotspot`, I wouldn't necessarily know how to update this new Rust dependency, so it might block me from doing future updates. A short explanation of how to do it immediately resolves that.
