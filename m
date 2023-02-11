From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots_0_16: 0.16.1 -> 0.16.2
Date: Sat, 11 Feb 2023 01:17:48 +0000
Message-ID: <215745.c1426554263@nixpkgs.nixlore.dev>
In-Reply-To: <215745@nixpkgs.nixlore.dev>
References: <215745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215745#issuecomment-1426554263
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: There are parallel PRs for river (#215709) and rivercarro (#215719).

The build failures of river and rivercarro seem to be new compared to #212110. They are due to river crashing with SIGLL (same error as in https://github.com/NixOS/nixpkgs/pull/215709#issuecomment-1426242222:
```
river> unpacking sources
river> unpacking source archive /nix/store/5qlxxp9vmfi64bwc3xbk57mzg90yzwy2-source
river> source root is source
river> patching sources
river> building
river> no Makefile or custom buildPhase, doing nothing
river> installing
river> /nix/store/3yfs41f4b60jya2gk6xikx4s97zsxjr0-stdenv-linux/setup: line 1574:    20 Illegal instruction     (core dumped) zig build -Drelease-safe -Dcpu=baseline -Dxwayland -Dman-pages --prefix $out install
```
But overall the failure seems to be unrelated to the wlroots bump, but more of a host CPU issue in the zig compiler.
