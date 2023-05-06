From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilog: 11.0 -> 12.0
Date: Sat, 06 May 2023 07:09:47 +0000
Message-ID: <229364.c1537074464@nixpkgs.nixlore.dev>
In-Reply-To: <229364@nixpkgs.nixlore.dev>
References: <229364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229364#issuecomment-1537074464
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm attempting to determine if these failures are an extant upstream bug independent of the package bump.

[extant packaging of the 12.0 release](https://repology.org/project/iverilog/versions):

- use the more lax `make check` target ([alpine](https://git.alpinelinux.org/aports/tree/community/iverilog/APKBUILD?id=fb3890eac2bb929b90a533d0efcc5282f0a7c488#n37))
- elide? ([arch](https://archlinuxarm.org/packages/aarch64/iverilog/files/PKGBUILD) [gentoo](https://gitweb.gentoo.org/repo/gentoo.git/tree/sci-electronics/iverilog/iverilog-12.0.ebuild))
- upstream CI seems to use only [x86 runners](https://github.com/steveicarus/iverilog/blob/master/.github/workflows/test.yml#L16) (nb: not familiar with the macos runner).

so, i'm trying to determine if these two tests have passed previously, but:
- the latest nixos [aarch64 build](https://hydra.nixos.org/build/216376970)'s [log](https://hydra.nixos.org/build/215912130/nixlog/1) seems to not run the `installCheckPhase`? (not familiar with Hydra, probably missing something.)
- simliarly, the [11.0 bump PR](https://github.com/NixOS/nixpkgs/runs/10305380991) passed the aarch64-linux build, but i can't seem to find the full log?

continuing to investigate but would appreciate pointers if i'm missing anything obvious :)
