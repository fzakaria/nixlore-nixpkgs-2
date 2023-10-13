From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Fri, 13 Oct 2023 13:19:01 +0000
Message-ID: <230569.c1761508378@nixpkgs.nixlore.dev>
In-Reply-To: <230569@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#issuecomment-1761508378
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @raboof! I'll look into test running and fixing this when I get to a Linux workstation.
```
nix develop --impure --expr '{pkgs ? import <nixpkgs> {}, ...}: pkgs.mkShell { buildInputs = [ (pkgs.puredata-with-plugins [ pkgs.gem ]) ]; }'
```
Hoping it's just a matter of adding libndi to buildInputs.
