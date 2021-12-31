From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Fri, 31 Dec 2021 02:10:17 +0000
Message-ID: <152840.c1003240862@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1003240862
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for picking up development towards macOS.

On Thu 30 Dec 2021, Samuel Ainsworth wrote:
> 
> Add support for Julia on aarch64-darwin. Unfortunately the upstream test suite is failing even outside the nix build environment (https://github.com/JuliaLang/julia/issues/43614), so the test suite is disabled on aarch64-darwin until that is resolved.

You will need to disable *individual* failing tests by patching them out for macOS – as we have done in the past for Linux [1]. Make sure to reference the upstream issue in the patch(es) so that other maintainers can more easily determine when the patches can safely be removed. Disabling the entire test suite is needlessly risky given the number of Julia-related failures we have seen on macOS in particular.

[1]: https://github.com/NixOS/nixpkgs/blob/release-21.11/pkgs/development/compilers/julia/patches/1.6-bin/0002-nix-Skip-tempname-test-broken-in-sandbox.patch

> - [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))

Once you have tests enabled again, do make sure to set `sandbox = true` as it catches plenty of issues.

The patch itself looks pretty clean. But are you not committing to becoming a maintainer? Neither myself or @7c6f434c have access to macOS for development, so I would really like to have someone reliable that can take on the heavy lifting for new releases and the much lighter duty of version bumps. Otherwise I fear that failures on macOS could delay merges of new Julia versions and version bumps if we commit to supporting it – akin to how the source-based v1.0.x and v1.5.0x are currently stuck in limbo.

Lastly, would it be possible to add macOS support for julia_16-bin to the PR as well? It feels odd if we would support macOS for Stable, but not the LTS.
