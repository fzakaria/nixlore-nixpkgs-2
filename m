From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copy/move LaTeXML outside of perl-packages
Date: Wed, 31 Mar 2021 18:46:46 +0000
Message-ID: <117740.c811337268@nixpkgs.nixlore.dev>
In-Reply-To: <117740@nixpkgs.nixlore.dev>
References: <117740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117740#issuecomment-811337268
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, after some reading of nixpkgs, I gather that `buildEnv` is the idiomatic way, and it's also very simple
```nix
{ buildEnv, perlPackages }:
let LaTeXML = perlPackages.LaTeXML; in
buildEnv {
  inherit (LaTeXML) meta;
  name = "latexml-${LaTeXML.version}";
  paths = [ LaTeXML ];
  pathsToLink = [ "/bin" "/share" ];
}
```
It seems easy to generalise to a `toPerlApplication`, just make a thin wrapper around `buildEnv` with defaults and `pname` instead of `name`. That could help with a few other packages (`xmlsort`, `exiftool`, ...).

At this stage, I can send a PR just for `latexml`. It seems solid and it can be reviewed later. But if you are mulling over a generic `toPerlApplication`, I suppose I should wait!
