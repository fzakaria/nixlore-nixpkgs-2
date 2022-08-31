From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pin nixpkgs registry to pkgs.path via nix.settings.registry
Date: Wed, 31 Aug 2022 18:30:46 +0000
Message-ID: <189113.c1233277513@nixpkgs.nixlore.dev>
In-Reply-To: <189113@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113#issuecomment-1233277513
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support the idea. Does not work on my machine:
```
error: attribute 'outPath' missing

       at /nix/store/1ygz8a75ds7rwfpixmwwcr67pj0czxmh-nixpkgs-patched-a63021a/nixos/modules/services/misc/nix-daemon.nix:436:26:

          435|                   type = "path";
          436|                   path = config.flake.outPath;
             |                          ^
          437|                 } // filterAttrs
(use '--show-trace' to show detailed location information)
```
`outputs` typically doesn't return an `outPath`.

For the record I'm building a custom iso but I don't think that makes a difference.
