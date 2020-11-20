From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update minizinc, clean expression
Date: Fri, 20 Nov 2020 01:04:28 +0000
Message-ID: <104331.c730745803@nixpkgs.nixlore.dev>
In-Reply-To: <104331@nixpkgs.nixlore.dev>
References: <104331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104331#issuecomment-730745803
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work for me for minizinc itself, there's some problems with compiling the IDE.
```nix
let 
  inherit (import <nixpkgs> {}) fetchFromGitHub;

  version = "2.5.2";

  overlays = [ (self: super: {
    minizinc = super.minizinc.overrideAttrs (old: {
      inherit version;
      src =  fetchFromGitHub {
        owner = "MiniZinc";
        repo = "libminizinc";
        rev = version;
        sha256 = "1z1la8ckqb8ln26yvi9hs4177lvs4a0l5g90xm2x622mq2f9v1xm";
        };
      patches = [];
      });

    minizincide = super.minizincide.overrideAttrs (old: {
      inherit version;
      src = fetchFromGitHub {
        owner = "MiniZinc";
        repo = "MiniZincIDE";
        rev = version;
        sha256 = "12a781a4fcxmy8l39sr3xvvi0j2gdhnfbggxfggabi2cach84h83";
        };
      });
    }) ];

in
  with import <nixpkgs> { inherit overlays; }; mkShell { buildInputs = [ minizincide gecode ]; } 
```
