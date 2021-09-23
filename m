From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] tix: fix build on darwin
Date: Thu, 23 Sep 2021 09:17:55 +0000
Message-ID: <139114.rc714615471@nixpkgs.nixlore.dev>
In-Reply-To: <139114.patch.56d9b433368c@nixpkgs.nixlore.dev>
References: <139114@nixpkgs.nixlore.dev> <139114.patch.56d9b433368c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139114#discussion_r714615471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tix/default.nix b/pkgs/development/libraries/tix/default.nix
> @@ -13,6 +27,13 @@ tcl.mkTclDerivation {
> [...]
>      })
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # Remove duplicated definition of XLowerWindow
> +    (withoutOrig (fetchpatch {
> +      url = "https://raw.githubusercontent.com/macports/macports-ports/3beadafcd38556a2d542f8b5e42434a93b109b2c/x11/tix/files/patch-tk_aqua.diff";
> +      extraPrefix = "";
> +      sha256 = "1n5ajm5dmpmx9mdxvgaa8a0mp2ipms69dw6hnr9g6m1qxyf6m54n";
> +    }))

It would be way easier to edit the patch.
