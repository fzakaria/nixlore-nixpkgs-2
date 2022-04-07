From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Thu, 07 Apr 2022 15:13:06 +0000
Message-ID: <161977.c1091863478@nixpkgs.nixlore.dev>
In-Reply-To: <161977@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#issuecomment-1091863478
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build `coq-dev` using this branch, and it fails with:
```
Error: cannot find 'ocamlfind' in your path!
Please adjust your path or use the -ocamlfind option of ./configure
Configuration script failed!
```
Here's my expression for `coq-dev`:
```
coq_HEAD = with pkgs; pkgs.lib.overrideDerivation self.coq_8_15 (attrs: rec {
  version = "dev";
  name = "coq-${version}";
  coq-version = version;
  buildIde = false;
  src = ~/src/coq;
  buildInputs = attrs.buildInputs
    ++ (with pkgs; [
      texlive.combined.scheme-full which hevea fig2dev imagemagick_light git
    ]);
});
```
