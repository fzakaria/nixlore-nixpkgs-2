From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sun, 31 Jan 2021 03:55:23 +0000
Message-ID: <105026.c770321175@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-770321175
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get rid of warnings and compile ruby by doing what @r-burns suggested here:

* https://github.com/NixOS/nixpkgs/issues/101330#issuecomment-716083962

Three patches in my branch make it work, @thefloweringash please feel free to cherry pick:

* https://github.com/bobrik/nixpkgs/commit/6e52dcc13e4528b913c26651c9d03918c6b146f4 gets rid of `-sdk_version` linker warning
* https://github.com/bobrik/nixpkgs/commit/d5fc326e51f84de242a616d63083ddf64ff9b26c bumps `-macosx_version_min` default from 10.12 to 10.16 (weird that it's undefined though!)
* https://github.com/bobrik/nixpkgs/commit/559f6d38c15bc7c551bfec539fad201b9eb55171 gets rid of `passed two min versions` warning

I doubt it's the perfect way to address the issue, but it works and it's at least a start.

```
$ file $(which ruby)
/Users/ivan/.nix-profile/bin/ruby: Mach-O 64-bit executable arm64
```
