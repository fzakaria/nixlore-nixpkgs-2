From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Fri, 07 Jun 2024 05:21:51 +0000
Message-ID: <233509.c2154059334@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-2154059334
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> try using `libGL.dev` instead of `libGL`.

That won't address anything. Ultimately for precompiled programs, you either need to modify `RPATH`, wrap the binary, or set up an FHS env (depending on how the program tries to access the shared lib, and whether `patchelf` even works).

Easiest option to try first is

```nix
appendRunpaths = [ ( lib.makeLibraryPath [ libGL ] ) ];
```
