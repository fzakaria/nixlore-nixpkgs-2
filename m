From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.sonnet: make the build deterministic
Date: Thu, 14 Oct 2021 07:47:49 +0000
Message-ID: <141463.c943101385@nixpkgs.nixlore.dev>
In-Reply-To: <141463@nixpkgs.nixlore.dev>
References: <141463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141463#issuecomment-943101385
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this fix is not acceptable how do you see ideal fix?

Here is some background:

`sonnet` serializes `QHash` into global resources (`char[]`) constant with `operator<<()` without much preprocessing:
- https://github.com/KDE/sonnet/blob/master/data/parsetrigrams.cpp#L49-L50
- https://github.com/KDE/sonnet/blob/master/src/core/CMakeLists.txt#L16-L20
- https://github.com/qt/qtbase/blob/dev/src/corelib/serialization/qdatastream.h#L469-L472
- https://github.com/qt/qtbase/blob/dev/src/corelib/serialization/qdatastream.h#L319-L330

Tl;DR: it iterates QHash in whatever order it happens to return items (depends on random seed) and bakes it right into sonnet binary.

On deserialization those resources are used as is with QHash deserializer:
- https://github.com/KDE/sonnet/blob/master/src/core/guesslanguage.cpp#L628-L638
