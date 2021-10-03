From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 03 Oct 2021 16:48:04 +0000
Message-ID: <107056.rc720855201@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r720855201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plplot/default.nix b/pkgs/development/libraries/plplot/default.nix
> @@ -11,6 +21,21 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  buildInputs = [
> +  ]
> +  ++ lib.optional enableWX wxWidgets
> +  ++ lib.optional enableXWin libX11
> +  ;

```suggestion
  buildInputs = lib.optional enableWX wxWidgets
    ++ lib.optional enableXWin libX11;
```
