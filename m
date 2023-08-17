From: "mukilan" <mukilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: also patch binaries in bin/gcc-ld/
Date: Thu, 17 Aug 2023 17:24:18 +0000
Message-ID: <249695.c1682680681@nixpkgs.nixlore.dev>
In-Reply-To: <249695@nixpkgs.nixlore.dev>
References: <249695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249695#issuecomment-1682680681
X-GitHub-Login: mukilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this PR as I think this fix isn't sufficent to actually run the programs compiled with `-Zgcc-ld=lld`. First of all, the ld.lld is a wrapper that calls `../rust-lld` and that also needs to have rpath set to include zlib. In addition, the linker provided by rustup don't respect NIX_LDFLAGS and won't set rpath from the buildEnv packages.
