From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Sun, 25 Feb 2024 17:25:53 +0000
Message-ID: <232458.c1963006381@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1963006381
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into this again, and tried adapting the patch I'd used before to the recent changes. Here's my (WIP) diff: https://github.com/mcwitt/nixpkgs/commit/91b42974848bf83349f8643f7340c8e6003e38ec

Unfortunately I'm running into an issue with this approach. I'm having trouble parsing the [log](https://gist.github.com/mcwitt/94dc7b39d18a8b9903d70bfefac81672#file-nsight_systems_build_log) for the relevant error, but near the end is

> include-in-cudatoolkit-root: File exists
/nix/store/d17m80zskx3khxj6z8hhpy2d16807rax-nsight_systems-2023.2.3.1004-bin/bin

@SomeoneSerge wondering if you might have an idea what this means and how to fix?

edit: oops, I think I did find the relevant error, which I'd missed before because it's not included in the `nix log` output, but printed by `nix build`:

> error: build of '/nix/store/phf3gkqw34pcbpsy9m1f11pv6hgdk91w-nsight_systems-2023.2.3.1004.drv' on 'ssh://builder@xxxxx' failed: error: cycle detected in build of '/nix/store/phf3gkqw34pcbpsy9m1f11pv6hgdk91w-nsight_systems-2023.2.3.1004.drv' in the references of output 'bin' from output 'out'

Seems like right now the `bin` output only contains launcher scripts, which should reference binaries in `out` (but nix forbids this because `out` already references `bin` and this would create a cycle). Maybe we could move the binaries to `bin` as well? I'm not sure I understand the constraints involved.
