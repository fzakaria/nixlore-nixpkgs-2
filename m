From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableDebugging` does not work anymore: `error: attribute 'override' missing`
Date: Mon, 06 Sep 2021 20:59:06 +0000
Message-ID: <136756.c913850557@nixpkgs.nixlore.dev>
In-Reply-To: <136756@nixpkgs.nixlore.dev>
References: <136756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136756#issuecomment-913850557
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's surprising. Here is my attempt at current master checkout:
```
$ nix-build -I nixpkgs=. -E 'with import <nixpkgs> {}; enableDebugging hello'
error: attribute 'override' missing

       at /tmp/nixpkgs/pkgs/stdenv/adapters.nix:210:5:

          209|   keepDebugInfo = stdenv:
          210|     stdenv.override (old: {
             |     ^
          211|       mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
```
I tried removing `~/.nixpkgs` and seeing the same failure. I wonder why it works for you. Might be a different stdenv?
