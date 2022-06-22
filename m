From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexend: init at 0.pre+date=2022-01-27
Date: Wed, 22 Jun 2022 16:39:13 +0000
Message-ID: <178231.rc904002906@nixpkgs.nixlore.dev>
In-Reply-To: <178231.rc903695919@nixpkgs.nixlore.dev>
References: <178231@nixpkgs.nixlore.dev> <178231.rc903695919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178231#discussion_r904002906
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lexend/default.nix b/pkgs/data/fonts/lexend/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cd fonts
> +    for f in *; do
> +      mkdir -p $out/share/fonts/truetype/lexend/$f
> +      install $f/ttf/* $out/share/fonts/truetype/lexend/$f/
> +    done

I don't think it's working properly, or I'm missing something. This derivation copies everything from the unpack dir to `$out`
```nix
{ lib
, fetchFromGitHub
}:
let
  pname = "lexend";
  version = "0.pre+date=2022-01-27";
  rev = "57e6c14e2a9b457e8376044a31525c2100297e9c";
in
fetchFromGitHub {
  name = "${pname}-${version}";

  owner = "googlefonts";
  repo = pname;
  inherit rev;
  sha256 = "sha256-p1Yc+mM/felZuhpSrzltLdMcFG9ZP5riW3QmAYRFAf4=";

  postFetch = ''
    tar -xf $downloadedFile --strip=1
    mkdir -p $out/share/{fonts/truetype,doc}/lexend

    for f in fonts/*; do
      mkdir -p $out/share/fonts/truetype/lexend/$f
      cp -r fonts/$f/ttf/* $out/share/fonts/truetype/lexend/$f/
    done

    cp README.md documentation $out/share/doc/lexend
  '';

  meta = with lib; {
    homepage = "https://www.lexend.com";
    description = "A variable font family designed to aid in reading proficiency";
    license = licenses.ofl;
    platforms = platforms.all;
    maintainers = with maintainers; [ fufexan ];
  };
}
```
