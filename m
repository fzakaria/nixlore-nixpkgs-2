From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: build builtins on darwin
Date: Thu, 20 Oct 2022 08:48:30 +0000
Message-ID: <186575.c1285162963@nixpkgs.nixlore.dev>
In-Reply-To: <186575@nixpkgs.nixlore.dev>
References: <186575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186575#issuecomment-1285162963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge introduced an evaluation issue:
```
$ nix eval -f pkgs/top-level/release.nix --arg supportedSystems '[ "aarch64-darwin" ]' stdenvBootstrapTools.aarch64-darwin.dist.outPath
error: infinite recursion encountered

       at pkgs/stdenv/generic/make-derivation.nix:295:14:

          294|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          295|       inherit stdenv;
             |              ^
          296|
(use '--show-trace' to show detailed location information)
```

There's a longer sad story for [that job](https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/stdenvBootstrapTools.aarch64-darwin.dist).  By an accident it wasn't evaluated and built by Hydra for a few months &ndash; and in the meantime it stopped working.  Fixing it completely would be nice, as normally the `nixpkgs-22.11-darwin` channel would block on it (soon to be created).
