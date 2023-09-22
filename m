From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: define default C&C++ versions for compilers
Date: Fri, 22 Sep 2023 18:13:58 +0000
Message-ID: <255979.r1640442741@nixpkgs.nixlore.dev>
In-Reply-To: <255979@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979#pullrequestreview-1640442741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are no examples of `defaultCStandard` being used, so it should not be included.

Moreover, the C++ standard in use is not a property of the compiler.  It is a property of the compiler *as well as the flags passed to the compiler*.  This includes lots of things, like `NIX_CFLAGS_COMPILE` and overlays.  Putting these values in `passthru` attributes will lead to incorrect results and headaches in the future.

If a codebase needs a particular version of the C++ standard, it can specify that need with `-std=`.

In the unlikely case that a codebase needs to know the standard used by the compiler without changing it, that can be detected by invoking the compiler.  In fact, `autoconf` does precisely this.  Detecting these values with compilation attempts is the right way to do this.  It will pick up any extra flags added by `NIX_CFLAGS_COMPILE` or even ordinary `CFLAGS` environment variables.

Detect, don't define.

This whole issue looks like a CMake problem IMHO.
