From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build any nodePackages_latest package: ENOTCACHED
Date: Thu, 21 Jul 2022 20:01:06 +0000
Message-ID: <132456.c1191880274@nixpkgs.nixlore.dev>
In-Reply-To: <132456@nixpkgs.nixlore.dev>
References: <132456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132456#issuecomment-1191880274
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use `pnpm.overrideAttrs (oldAttrs: { <...> })` to override `dontNpmInstall` in the derivation, which seemed to work on my machine:
```
[I] lily@bina ~> nix repl
Welcome to Nix 2.10.3. Type :? for help.

nix-repl> :lf nixpkgs
Added 12 variables.

nix-repl> :b legacyPackages.x86_64-linux.nodePackages_latest.pnpm.overrideAttrs (oldAttrs: {
            dontNpmInstall = true;
          })

This derivation produced the following outputs:
  out -> /nix/store/2qhhwzi2m8jhz0x7jfszcx808wfldalm-pnpm-7.3.0
[3 built, 2 copied (90.1 MiB), 47.4 MiB DL]
nix-repl>
```
Does that help?
