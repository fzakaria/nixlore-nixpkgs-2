From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zld 1.3.3
Date: Sat, 19 Mar 2022 15:33:37 +0000
Message-ID: <164663.c1073030433@nixpkgs.nixlore.dev>
In-Reply-To: <164663@nixpkgs.nixlore.dev>
References: <164663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164663#issuecomment-1073030433
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get exactly rpath problems.
So to be sure I've got
`export RUSTFLAGS="-Clink-arg=-fuse-ld=${pkgs.zld}/bin/zld`
then I get an error Library no loaded: @rpath/libLTO.dylib
Referenced from nix_zld_path/bin/zld
Reason tried nix_zld_path/bin/libLTO.dylib (no such file)

just replace nix_zld_path with the nix zld path.
So it's either missing something in the output derivation, or it's a matter of setting the rpath correctly.
Perhaps it needs a wrapper just like ld-wrapper
