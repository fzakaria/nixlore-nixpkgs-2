From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.64.0 -> 1.65.0
Date: Sat, 12 Nov 2022 18:18:54 +0000
Message-ID: <199664.c1312543497@nixpkgs.nixlore.dev>
In-Reply-To: <199664@nixpkgs.nixlore.dev>
References: <199664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199664#issuecomment-1312543497
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main question I would need an owner to resolve is whether we want to track upstream's LLVM exactly. This is requested in a comment that, right now, is in `1_64.nix`, which was originally committed in https://github.com/NixOS/nixpkgs/pull/76100 by @edolstra. @cstrahan @globin and @Havvy are maintainers of rustc whose opinions I think should matter.

If so, we need to wait for https://github.com/NixOS/nixpkgs/pull/194634 to land. If not, I can update this PR to do without that and create one to follow up when that's available. Without any owner opinion, I plan to wait for the LLVM update to land.

I could not run nixpkgs-review, because it required too much disk space and time. However, I did build a large sample of the applications listed on https://github.com/rust-unofficial/awesome-rust in my aarch64-darwin machine and on an x86_64-Linux machine from GitHub Actions.

~If it aids you in testing, on my Cachix cache **tjni**, I have LLVM 15 built from a previous iteration of https://github.com/NixOS/nixpkgs/pull/194634.~ I haven't yet, but I'm going to spin up a GitHub Actions runner to build firefox and thunderbird.

Edit: I built thunderbird successfully. My GitHub Actions runner terminated before firefox could finish, but it ran for quite awhile without any issues.
