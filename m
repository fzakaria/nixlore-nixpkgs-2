From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Sat, 10 Sep 2022 10:34:10 +0000
Message-ID: <172347.c1242698926@nixpkgs.nixlore.dev>
In-Reply-To: <172347@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#issuecomment-1242698926
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin @trofi 

Right, I’m sorry for falling of the face of the Earth and thank you for picking up the work, but *that* is [why the .pc file of a vendored library is relevant][1]: `glslang` bundles (an older version of) `spirv-headers` and *installs* its .pc file, which consequently trips this check. Per my notes, the same applies to `shaderc`. Both need the same patch as in `spirv-headers` applied somewhere inside their source tree.

My notes also show `gromacs` and `valhalla` as unfixed, but I honestly don’t remember what was difficult to fix about them. That should be it (as of May, don’t know about now).

[1]: https://github.com/NixOS/nixpkgs/pull/181875#discussion_r965389843
