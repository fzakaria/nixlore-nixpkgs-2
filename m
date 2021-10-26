From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultenv: reduce closure size
Date: Tue, 26 Oct 2021 13:12:28 +0000
Message-ID: <142945.rc736524677@nixpkgs.nixlore.dev>
In-Reply-To: <142945@nixpkgs.nixlore.dev>
References: <142945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142945#discussion_r736524677
X-GitHub-Login: roberth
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

Would it be possible to use existing helpers like `justStaticExecutables` in `top-level/all-packages.nix` instead?
It would be less ad hoc and follow the same pattern as `hercules-ci-agent` and `cachix`.
