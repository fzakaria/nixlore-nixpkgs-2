From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sat, 07 Oct 2023 00:38:10 +0000
Message-ID: <258614.c1751529938@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751529938
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I've found very confusing, and that is probably tangental to this patch; 
nixpkgs.clang-tools_{x} has a wrapped clangd and clang-scan-deps, but llvmPackages_{x}-clang-tools doesn't. Similarly llvmPackages_{x}-lld isn't wrapped, but llvmPackages_{x}.bintools contains a wrapped lld. I'd really appreciate if we could clean this up at some point. My desire for this is not a blocker for this patch though.

On another note; if we are updating llvmPackages_git as well, maybe we could get a CI for testing that nightly with the git commit from a given timestamp? That would probably really help rebasing the nix-specific patches when they break, and also would be genuinely useful for my day-to-day work. My dream would be to have an llvmPackages_nightly in git I can just pull to test things; perhaps that said CI could push to e.g. cachix for....
