From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Sat, 23 Jan 2021 08:40:19 +0000
Message-ID: <104091.c765889832@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-765889832
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rust and JDK work. Go seems to work, but PIE had to be disabled for `gitea`, so it needs more investigation. I have been running my system with this for more than a month without issue. Nearly all nixosTests pass with it; `nixosTests.charliecloud` seems to be the only one broken that is not broken on staging. In addition to PIE I added support for control flow integrity protection, stack clash protection, and C++ standard library hardening, but have not updated the commit message yet.
> 
> There is still an issue with Clang warning about `-pie` when it is not needed, and I don't have hardware to test AArch64 or Intel Control-flow Enforcement Technology.
> 
> There are also potential vulnerabilities in `nixUnstable` and `doxygen` that the C++ standard library hardening revealed, but I have not had time to investigate.
> 
> I strongly assume there still are packages broken by this, but I don't know the best way to build all packages.

We can build a branch in hydra to test this. We have https://github.com/nix-community/aarch64-build-box for testing on aarch64. Maybe we can give you an account there as well.
