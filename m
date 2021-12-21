From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra jobs should more predictably import nixpkgs so that cache hits collide with flake imports
Date: Tue, 21 Dec 2021 11:36:22 +0000
Message-ID: <151534.c998707475@nixpkgs.nixlore.dev>
In-Reply-To: <151534@nixpkgs.nixlore.dev>
References: <151534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151534#issuecomment-998707475
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this isn't https://github.com/NixOS/nix/issues/3442

This is [the matching hydra job](https://hydra.nixos.org/build/161775659#tabs-details), and you can see from the reproduce script that it picked the same `shortRev`:

```
args+=(--arg 'nixpkgs' "{ outPath = $inputDir; rev = \"d87b72206aadebe6722944f541f55d33fd7046fb\"; shortRev = \"d87b722\"; revCount = $revCount; }")
```
