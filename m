From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: 0.7.85 -> 0.7.87
Date: Tue, 25 Apr 2023 18:56:18 +0000
Message-ID: <226516.rc1176913057@nixpkgs.nixlore.dev>
In-Reply-To: <226516.rc1170619384@nixpkgs.nixlore.dev>
References: <226516@nixpkgs.nixlore.dev> <226516.rc1170619384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226516#discussion_r1176913057
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -89,20 +89,19 @@ stdenv.mkDerivation (self: {
> [...]
> -    branch = "master";
> -    commit = "d8fa50e524c22f85ecb2e43108fd6a5501744351";
> -    inherit (self) version;
> -  in ''
> +   preConfigure = let
> +        # When the data below can't be obtained through git, the build process tries
> +        # to run `XEMU_COMMIT=$(cat XEMU_COMMIT)` (and similar)
> +        rev = "4a99fd0f1855fc52e15885812abd3ee4bb2b3847";

(Alternative) Don't bother putting in `master` and `rev`. A version alone is more than enough to fix the title. Thoughts? Idk. Removing those only make `About Xemu` looks a bit empty, but version is the only one that really matters.
