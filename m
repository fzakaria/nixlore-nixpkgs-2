From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Sun, 31 Jan 2021 21:43:49 +0000
Message-ID: <106984.c770455943@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770455943
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re2 had some fixes to disable thread local [google/re2@f2a896b](https://github.com/google/re2/commit/f2a896b2705ae56af32f95aa214e03b18a6a3469) and [google/re2@d8d0c66](https://github.com/google/re2/commit/d8d0c66b9c076b24aa9d622096b7debfb4a541fa)
> both should be included in the version used in bazel.

I believe that macro is to disable it for devices such as iphone, ipad etc. The authors would expect a mac to have thread_local support because it isn't written with Nix in mind, it is written expecting a standard OSX user with XCode etc. That is my reading of it anyway.

> Not clear whether clang on darwin in nix should have thread local support or not though.
> Also found this https://stackoverflow.com/questions/28094794/why-does-apple-clang-disallow-c11-thread-local-when-official-clang-supports/29929949#29929949

Yes, and if nixpkgs clang on darwin does not support thread_local, packages such as `re2` would not expect it. They would assume that users would be compiling on the official Apple toolchains.

I'm not entirely sure where this leaves us.

I think we either need some nixpkgs Darwin experts or it might be the end of the road for nixpkgs Bazel on Darwin? I'm not sure how feasible it would be to patch ourselves out of this problem very easily. From my perspective I would still prefer to have bazel available on darwin nixpkgs.
