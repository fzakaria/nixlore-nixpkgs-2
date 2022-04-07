From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Thu, 07 Apr 2022 16:26:11 +0000
Message-ID: <161977.c1091955087@nixpkgs.nixlore.dev>
In-Reply-To: <161977@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#issuecomment-1091955087
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that did the trick:
```
coq_HEAD = (self.coq_8_15.override {
  buildIde = false;
  version = ~/src/coq;
}).overrideAttrs (attrs: {
  buildInputs = attrs.buildInputs
    ++ (with pkgs; [
      texlive.combined.scheme-full which hevea fig2dev imagemagick_light git
    ]);
});
```
Now I wonder why my package builds with this version, while it fails with `master` in CI...
