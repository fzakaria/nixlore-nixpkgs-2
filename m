From: "TristanCacqueray" <TristanCacqueray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc96: bump memory and parallel
Date: Sun, 26 Mar 2023 22:57:33 +0000
Message-ID: <223284.c1484250991@nixpkgs.nixlore.dev>
In-Reply-To: <223284@nixpkgs.nixlore.dev>
References: <223284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223284#issuecomment-1484250991
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are welcome, thank you for testing the build!

So we need https://github.com/haskell-foundation/foundation/pull/572 . I tried to use a fetchPatch instead of cloning the branch, but that doesn't seems to work because of the subdir prefix:

```nix
{
        foundation = pkgs.haskell.lib.overrideCabal (hpPrev.foundation) {
          patches = [
            (pkgs.fetchpatch { # fetchpatch2 doesn't help
              url =
                "https://patch-diff.githubusercontent.com/raw/haskell-foundation/foundation/pull/572.patch";
              sha256 = "sha256-xn73YzxQNRcxYXw0R+QTQUgeSnWlBcO/BdPRS2bqmfI=";
              stripLen = 2;
              # includes = [ "foundation/*" ];
            })
          ];
        };
}
```

Otherwise, could we do the following?
```nix
{
        foundation = pkgs.haskell.lib.overrideCabal (hpPrev.foundation) {
          # https://github.com/haskell-foundation/foundation/pull/572
          src = let
            foundation-src = pkgs.fetchFromGitHub {
              owner = "Topsii";
              repo = "foundation";
              rev = "d3136f4bb8b69e273535352620e53f2196941b35";
              sha256 = "sha256-Kxf+yF8VrKVezQVBzrzrN6tOaoxl9f4Bub2IvalvMdA=";
	    };
	  in "${foundation-src}/foundation";
	};
}
```
