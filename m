From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fix idris with megaparsec override
Date: Mon, 22 Feb 2021 20:30:04 +0000
Message-ID: <114005.c783654507@nixpkgs.nixlore.dev>
In-Reply-To: <114005@nixpkgs.nixlore.dev>
References: <114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114005#issuecomment-783654507
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm afraid I'll have to have this spelled out for me. Not sure how to use this tool to test my changes in nixpkgs.

I tried following the instructions linked above, checking out my branch of nixpkgs with the fix, and got stuck here:
```
bash-4.4$ stack --nix build
Error parsing targets: The specified targets matched no packages.
Perhaps you need to run 'stack init'?
```
```
bash-4.4$ stack --nix build idris

Error: While constructing the build plan, the following exceptions were encountered:

In the dependencies for idris-1.3.3:
    Cabal-3.2.1.0 from stack configuration does not match >=2.4 && <3.1  (latest matching version is 3.0.2.0)
    aeson-1.5.5.1 from stack configuration does not match >=0.6 && <1.5  (latest matching version is 1.4.7.1)
    haskeline-0.8.1.1 from stack configuration does not match ==0.7.*  (latest matching version is 0.7.5.0)
    megaparsec-9.0.1 from stack configuration does not match >=7.0.4 && <9  (latest matching version is 8.0.0)
needed since idris is a build target.

Some different approaches to resolving this:

  * Set 'allow-newer: true'
    in /home/jgillberg/.stack/config.yaml to ignore all version constraints and build anyway.

  * Recommended action: try adding the following to your extra-deps
    in /home/jgillberg/.stack/global-project/stack.yaml:

- Cabal-3.0.2.0@sha256:f45ee078a8529d1ad3993767345ac83304c7f2ff5eec02c455a1dc200ad22c67,26714
- aeson-1.4.7.1@sha256:6d8d2fd959b7122a1df9389cf4eca30420a053d67289f92cdc0dbc0dab3530ba,7098
- haskeline-0.7.5.0@sha256:2d7f14c0d2e4054c0628216c2ed8e7de9f9c0b6f55f7026d5fe26f7726f40e45,4833
- megaparsec-8.0.0@sha256:362f85e243ecbcb550e1de6e5c74ba5a50c09edaa1208c99bc5b9fd242227fc6,3808

Plan construction failed.
```
```
bash-4.4$ nix-build --no-out-link -E 'with (import ./nixpkgs {}); haskellPackages.callHackage "idris" "1.3.3" {}'
...
Setup: Encountered missing or private dependencies:
aeson >=0.6 && <1.5, haskeline ==0.7.*, megaparsec >=7.0.4 && <9

error: --- Error ------------------------------------------------------------------------------------- nix-build
builder for '/nix/store/fj5ca7qy3b18h6rzgwsjcs37k8k56811-idris-1.3.3.drv' failed with exit code 1
```
