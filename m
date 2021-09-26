From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cbqn: init at unstable-2021-08-24
Date: Sun, 26 Sep 2021 12:04:45 +0000
Message-ID: <135665.rc716193875@nixpkgs.nixlore.dev>
In-Reply-To: <135665.patch.7ba64f592c12@nixpkgs.nixlore.dev>
References: <135665@nixpkgs.nixlore.dev> <135665.patch.7ba64f592c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135665#discussion_r716193875
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cbqn/default.nix b/pkgs/development/interpreters/cbqn/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    assert (bqn != null) == !useBytecode;
> +
> +    stdenv.mkDerivation rec {
> +      pname = "cbqn" + lib.optionalString useBytecode "-bytecode";
> +      version = "unstable-2021-08-24";
> +
> +      inherit src;
> +      patches = lib.optional useBytecode ./generated.patch;

I'd apply that unconditionally if possible. Simpler and makes sure it always breaks when the patch becomes stale (maybe we'll have a bootstrap method without bytecode later…).
