From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abseil-cpp: lock in provided vocabulary types
Date: Thu, 18 Aug 2022 21:38:00 +0000
Message-ID: <186490.c1219991110@nixpkgs.nixlore.dev>
In-Reply-To: <186490@nixpkgs.nixlore.dev>
References: <186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186490#issuecomment-1219991110
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently `absl::string_view` doesn't implement a conversion operator to `std::string_view`, which would be needed to assign to `std::string`. I pushed a patch for or-tools to fix that failure.

I mean, of course it doesn’t, because you’ve now configured it to never use `std::string_view`. Since that isn’t a configuration `or-tools` supports, I’m somewhat worried that we’ll need to maintain a growing number of patches like this over time.

What do you think of allowing `cxxStandard` to vary as long as `static = true` (which it is for `or-tools`)?

> I think we can try to switch over to the `std` provided implementations with 202206 and start phasing out the older LTSs soon.

Does 202206 change something relevant here?

Abseil’s `options.h` documents that forcing the `std` implementations “requires that all code using Abseil is built in C++17 mode or later”, which was evidently not the case at least as of #143967.
