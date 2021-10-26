From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultenv: reduce closure size
Date: Tue, 26 Oct 2021 19:04:28 +0000
Message-ID: <142945.rc736838330@nixpkgs.nixlore.dev>
In-Reply-To: <142945.rc736524677@nixpkgs.nixlore.dev>
References: <142945@nixpkgs.nixlore.dev> <142945.rc736524677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142945#discussion_r736838330
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/vaultenv/default.nix b/pkgs/development/tools/haskell/vaultenv/default.nix
> @@ -20,6 +20,13 @@ mkDerivation rec {
> [...]
>    '';
>  
> +  # Remove lib; this is an executable, not a library, we only need the binary.
> +  # The lib pulls in all of the Haskell dependencies and GHC as well, by
> +  # removing this we reduce the closure size by several gigabytes.
> +  postInstall = ''
> +    rm -r $out/lib
> +  '';

Ah cool, this looks like exactly what I need, thanks for pointing this out! It looks like internally it also runs `rm -rf $out/lib` (and a few other paths that are not present for Vaultenv).

I amended the commit, please take another look.
