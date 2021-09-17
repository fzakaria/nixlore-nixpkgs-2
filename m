From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCodium: hash mismatch in fixed-output derivation
Date: Fri, 17 Sep 2021 20:49:37 +0000
Message-ID: <138324.c922073271@nixpkgs.nixlore.dev>
In-Reply-To: <138324@nixpkgs.nixlore.dev>
References: <138324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138324#issuecomment-922073271
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this will fix itself with the next channel tick of unstable.

In the meantime, you could do the following if you _really_ need to update your system right now:

```nix
let 
  master = import (builtins.fetchTarball "httsp://github.com/nixos/nixpkgs/archive/master.tar.gz") { };
in
{
  enviornment.systemPackages = [
    master.vscodium
  ];
}
``` 

See also: https://github.com/VSCodium/vscodium/issues/847
