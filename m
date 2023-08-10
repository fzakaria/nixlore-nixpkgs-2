From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extra-utils` is not allowed to refer to the following paths `util-linux-2.39-mount`
Date: Thu, 10 Aug 2023 00:40:29 +0000
Message-ID: <243820.c1672367144@nixpkgs.nixlore.dev>
In-Reply-To: <243820@nixpkgs.nixlore.dev>
References: <243820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243820#issuecomment-1672367144
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed:

```
$ nix eval github:NixOS/nixpkgs/nixos-23.05#util-linux.outputs
[ "bin" "dev" "out" "lib" "man" "debug" ]
```

And in fact:

```
$ nix eval github:NixOS/nixpkgs/nixos-23.05#util-linux.version
"2.38.1"
```

Which is a different util-linux version number than we see in your error message.

Finally, your nix flake metadata says your using e9ca92b55bed47696cc7cc25d3f854a1e2e01f86, and:

```
$ nix eval github:NixOS/nixpkgs/e9ca92b55bed47696cc7cc25d3f854a1e2e01f86#util-linux.version
"2.38.1"
```

So something fishy is going on here. You've got an overlay or override or something that's pulling in a different util-linux from unstable. Either that or there's some other build that's occurring as an unexpected transitive dependency that's building a nixos system using an unstable nixpkgs that doesn't contain the fix. Either way, I feel fairly confident in saying this is some obscure and subtle user error.
