From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abseil-cpp: lock in provided vocabulary types
Date: Fri, 19 Aug 2022 04:15:48 +0000
Message-ID: <186490.c1220230753@nixpkgs.nixlore.dev>
In-Reply-To: <186490@nixpkgs.nixlore.dev>
References: <186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186490#issuecomment-1220230753
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, of course it doesn’t, because you’ve now configured it to never use std::string_view. Since that isn’t a configuration or-tools supports, I’m somewhat worried that we’ll need to maintain a growing number of patches like this over time.
>
> What do you think of allowing `cxxStandard` to vary as long as `static = true` (which it is for `or-tools`)?

I think it's better to patch `or-tools` than to complicate the interface to `abseil`. I wouldn't expect this to require too many patches like this, but the risk of it is the reason I suggested to switch to the standard implementations in a somewhat timely manner.

> > I think we can try to switch over to the `std` provided implementations with 202206 and start phasing out the older LTSs soon.
> 
> Does 202206 change something relevant here?

No, but in my opinion a new version is a good opportunity to do the switch.

> Abseil’s `options.h` documents that forcing the `std` implementations “requires that all code using Abseil is built in C++17 mode or later”, which was evidently not the case at least as of #143967.

`grpc` and dependents work fine with C++17. [Fedora](https://src.fedoraproject.org/rpms/grpc/blob/f37/f/grpc.spec), [Arch](https://github.com/archlinux/svntogit-community/blob/packages/grpc/trunk/PKGBUILD#L36), and [Homebrew](https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/grpc.rb#L64) all do this already, so we wouldn't be the only ones.
