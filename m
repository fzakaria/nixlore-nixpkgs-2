From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: Bundle all *.o files from libc
Date: Fri, 08 Sep 2023 18:06:35 +0000
Message-ID: <253760.c1712046919@nixpkgs.nixlore.dev>
In-Reply-To: <253760@nixpkgs.nixlore.dev>
References: <253760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253760#issuecomment-1712046919
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested aarch64-linux(native remote nixbuild.net) but i was not able to build because
`nix build ".#stdenv.__bootPackages.stdenv.__bootPackages.libxcrypt" --system aarch64-linux --impure -j0 --rebuild` fails even without the changes here
`libxcrypt> FAIL test/alg-yescrypt (exit status: 1)` 


ping @lovesegfault who did a bootstrap update in https://github.com/NixOS/nixpkgs/pull/207135

all gcc bootstrap files have to be updated

cross-trunk could be used like was done here https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/bootstrap-files/armv7l.nix
https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-jobs
