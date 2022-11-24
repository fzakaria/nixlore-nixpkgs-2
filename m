From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix callHackageDirect hash on nix 2.3
Date: Thu, 24 Nov 2022 00:03:05 +0000
Message-ID: <202583.c1325784181@nixpkgs.nixlore.dev>
In-Reply-To: <202583@nixpkgs.nixlore.dev>
References: <202583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202583#issuecomment-1325784181
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand what the relevance of Nix 2.3 is to this PR.

I'm currently on Nix 2.8.0, and at `master` here's what currently happens if I do `callHackageDirect` and leave off the `sha256` argument:
```console
$ nix repl '<nixpkgs>'
nix-repl> haskellPackages.callHackageDirect { pkg = "lens"; ver = "5.0.1"; } {}
error: 'callHackageDirect' at /nix/store/9mysxslqmvzqns89zchkphz3hx5hl1hw-nixpkgs/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:192:25 called without required argument 'sha256'
```
I think something like the following would be much more helpful:
```console
nix-repl> haskellPackages.callHackageDirect { pkg = "lens"; ver = "5.0.1"; } {}
Warning: You forgot to specify the attribute `sha256` in the attrset passed to callHackageDirect.
    Defaulting to `lib.fakeSha256`.  This should error out, and Nix will give you the correct hash to use.
    You should edit your call to `callHackageDirect` to look like the following:
        callHackageDirect { pkg = "lens"; ver = "5.0.1"; sha256 = "sha256-AA...AA="; } {}
error: hash mismatch in fixed-output derivation '/nix/store/amfbbrd8rxv8yzjh3g7i49b4y2fbm1ax-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-mmH1AzFIFT04UFsqOInYaQFaVfzxgQ5D5k/fRpsYE8o=
```
This PR currently does now get the `hash mismatch` error to show, but it doesn't yet show the `Warning:` message.  I personally think the `Warning: ` message is important so that users know what is going on.
