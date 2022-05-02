From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: how to get texdoc to work?
Date: Mon, 02 May 2022 08:06:03 +0000
Message-ID: <118757.c1114598043@nixpkgs.nixlore.dev>
In-Reply-To: <118757@nixpkgs.nixlore.dev>
References: <118757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118757#issuecomment-1114598043
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, using this:
``` nix
  tl = pkgs.texlive.combine {
    inherit (pkgs.texlive) scheme-full;
    # see nixpkgs/pkgs/tools/typesetting/tex/texlive/combine.nix
    pkgFilter = (pkg:
      pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "core"
      || pkg.tlType == "doc" );
  };
```
It now get's one step further (on nixos-unstable), i.e. no error, but it does not find any documentation. 
@xworld21 with your PRs is there anything else that is necessary?
