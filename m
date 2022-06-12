From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an authentication plugin to cyrus sasl for XOAUTH2
Date: Sun, 12 Jun 2022 08:30:38 +0000
Message-ID: <108480.c1153102025@nixpkgs.nixlore.dev>
In-Reply-To: <108480@nixpkgs.nixlore.dev>
References: <108480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108480#issuecomment-1153102025
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`SASL_PATH` looks to be working, I've used it to glue in XOAUTH2 plugin from `libkgapi` to `kdepim-runtime`, so KMail can receive mail from Gmail:
```nix
(libsForQt5.kdepim-runtime.overrideAttrs (finalAttr: previousAttrs: {
  qtWrapperArgs = [ ''--prefix SASL_PATH : ${pkgs.cyrus_sasl}/lib/sasl2:${pkgs.libsForQt5.libkgapi}/lib/sasl2'' ];
}))
```
It probably should propagate somehow from `buildInputs`.
