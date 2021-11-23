From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkShell` alternative that doesn't include stdenv, for use with `direnv` or impure `nix develop`
Date: Tue, 23 Nov 2021 01:37:31 +0000
Message-ID: <147060.c976092238@nixpkgs.nixlore.dev>
In-Reply-To: <147060@nixpkgs.nixlore.dev>
References: <147060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147060#issuecomment-976092238
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can work without the shell hooks, there is already `nix shell`:
```
# env -i $(which nix) shell nixpkgs#hello -c /usr/bin/env | grep PATH
PATH=/nix/store/lj6qjfzhk25ynvyk7d6i6a2v5k9aa5gp-hello-2.10/bin
```
Otherwise, unsetting of unwanted paths can be done in the `shellHook`.
