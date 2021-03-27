From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copy/move LaTeXML outside of perl-packages
Date: Sat, 27 Mar 2021 00:34:49 +0000
Message-ID: <117740.c808604568@nixpkgs.nixlore.dev>
In-Reply-To: <117740@nixpkgs.nixlore.dev>
References: <117740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117740#issuecomment-808604568
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got just a bit creative:
```nix
{ lib, linkFarm, perlPackages }:
let LaTeXML = perlPackages.LaTeXML; in
lib.addMetaAttrs
  LaTeXML.meta
  (linkFarm "latexml-${LaTeXML.version}" [
    { name = "bin"; path = LaTeXML + "/bin"; }
    { name = "share"; path = LaTeXML + "/share"; }
  ])
```
It does exactly what I'd like – `latexml` is a binary + docs only package independent of perl, while the modules (with their own binaries) remain available under `perlPackages`. And the two versions conflict with each other, which seems wise.

But I haven't seen other packages use `linkFarm` in this way. Is that too hacky?
