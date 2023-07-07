From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Fri, 07 Jul 2023 12:31:57 +0000
Message-ID: <240333.c1625347648@nixpkgs.nixlore.dev>
In-Reply-To: <240333@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1625347648
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### find the correct target to build (help needed)
> 
> I could not figure out how to produce a static library as the Make-based build did. I think the CMake-based build could do this, but I'm hoping the Bazel-based build can do it too somehow if you give it the right target/config.
> 

Apparently Bazel does not support producing statically linked libraries. See: https://github.com/bazelbuild/bazel/issues/1920
The docs for TensorFlow Lite also mention that the `libtensorflow-lite.a` output is only intended for consumption by CMake.

I think it makes most sense to switch to producing .so files instead of trying to Frankenstein together the previous static output when it's unclear if anybody would need it.
