From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: repeatedly having to add `Mathematica_13.1.0_BNDL_LINUX.sh` to nix store is annoying
Date: Sun, 25 Sep 2022 13:05:09 +0000
Message-ID: <192886.c1257190311@nixpkgs.nixlore.dev>
In-Reply-To: <192886@nixpkgs.nixlore.dev>
References: <192886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192886#issuecomment-1257190311
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're probably running `nix-collect-garbage` or have [auto garbage-collecting](https://nixos.wiki/wiki/Storage_optimization) set up - those remove any manually-added files, since `nix-store --add-fixed` (or, equivalently, `nix store add-path`) don't register the files as garbage-collection roots.

Instead of running `nix-store --add-fixed`, I'd try referencing the file somehow in your `flake.nix` / `configuration.nix` - a _very_ rough idea could be:
```
environment.variables.MATHEMATICA = ./path-to-your-mathematica;
```
This will prevent the Nix's garbage collector from removing Mathematica's installer, since it will see that it's referenced somewhere.

Arguably, it's a hack, so maybe there exists a better way, too.
