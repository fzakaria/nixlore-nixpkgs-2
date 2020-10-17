From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Sat, 17 Oct 2020 08:00:39 +0000
Message-ID: <95542.c710769692@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-710769692
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a test for compiling blog_os and cleaned up a little. I put these in changes small commits so that they're easy to review.

I added `assert useSysroot -> !(args.doCheck or true)` and relevant documentation stating that tests won't work because custom sysroots are being built without the `std` crate (is this a blocking issue for this PR?).

I also pushed a commit (https://github.com/NixOS/nixpkgs/pull/95542/commits/d884b2d877cfda8247a6ee49f5c26ba3133c3889) that sets the `RUSTFLAGS` environment variable as a derivation attribute instead of injecting it into buildPhase. This seems cleaner, but I'd like for the change to be reviewed since it's a notable last-minute change. I'd be happy to revert this commit if so desired.

P.S. Feel free to rename this PR and the final commit to Nixpkgs to `buildRustPackage: support custom targets`. I forgot where the original `makeRustPlatform` text in the title came from.
