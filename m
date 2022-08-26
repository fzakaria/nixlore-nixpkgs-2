From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Fri, 26 Aug 2022 13:12:19 +0000
Message-ID: <183108.rc956028957@nixpkgs.nixlore.dev>
In-Reply-To: <183108.rc955356067@nixpkgs.nixlore.dev>
References: <183108@nixpkgs.nixlore.dev> <183108.rc955356067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183108#discussion_r956028957
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-math/default.nix b/pkgs/data/fonts/fira-math/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    name = "FiraMath-Regluar.otf";
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -D $src -t $out/share/fonts/opentype/
> +  '';

```nix
{ lib, fetchurl, stdenv }:

let
  version = "0.3.4";
in
fetchurl {
  name = "fira-math-${version}";

  url = "https://github.com/firamath/firamath/releases/download/v${version}/FiraMath-Regular.otf";

  postFetch = ''
    install -D $downloadedFile -t $out/share/fonts/opentype/
  '';

  sha256 = "sha256-ICjL091NjAzxYIUg60dZlWqDpnkx17bY58MTUgGG41s=";

  meta = with lib; {
    description = "Math font with Unicode math support based on FiraSans and FiraGO";
    homepage = "https://github.com/firamath/firamath";
    license = licenses.ofl;
    maintainers = [ maintainers.loicreynier ];
    platforms = platforms.all;
  };
}
```

While trying to do so I have an error at the `$out` directory creation that I can't solve. Is this the correct usage of standalone `fetchurl`?
