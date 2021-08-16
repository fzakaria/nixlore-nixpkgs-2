From: "sledgehammervampire" <sledgehammervampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Mon, 16 Aug 2021 10:00:57 +0000
Message-ID: <133655.rc689401101@nixpkgs.nixlore.dev>
In-Reply-To: <133655.rc689393568@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.rc689393568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689401101
X-GitHub-Login: sledgehammervampire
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

I generated the Cargo.lock file using `cargo generate-lockfile` from a clone of the repo specified in the src block, since it was missing and the builder wants a lock file.
