From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Fri, 08 Aug 2025 22:26:45 +0000
Message-ID: <239198.c3169445606@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3169445606
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got time to look at this PR again. `compressDrvWeb` definitely makes things simpler. I however have my doubts about the correct integration into nextcloud.
- Applying the compression at the nixos module is easy but misses my point opening this PR – the compressed version would not be built by hydra. ❌
- Unconditionally wrapping around the package(s) annoys people changing something with the packages, as this always requires a rebuild with compression. ❌
- The proposed solution, moving the compressed artifacts into `passthru` leads to doubts on my side. Wouldn't people get confused if they change the package, but when forgetting to turn off compression, still get served unmodified assets? A detection/warning in that case would be good. Otherwise, this solution is doable. ❓️
- Another method I considered: Adding `pkgs.nextcloud31-compressed` package next to `pkgs.nextcloud31` (and for v30). This way, people changing stuff either use the uncompressed version anyway, or also trigger a recompress on the compressed version. In some way, this is the best of all worlds. The only downside I see: Cluttering the pkgs namespace and a tiny additional maintenance effort when new major versions are added. ❓️

I get the feeling that @SuperSandro2000's overriding of `passthru.override` serves an important purpose, but I don't quite get what.

I made a new experimental draft at https://github.com/NixOS/nixpkgs/pull/432093. My remaining issue is that using `passthru.compressed`, a new derivation is used and the base derivation arguments cannot easily be overridden.
I also tried experimenting with `lib.extendDerivation`, but that didn't really help either.
