From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grpc: does not build on aarch64-linux
Date: Wed, 14 Dec 2022 05:52:58 +0000
Message-ID: <205887.c1350435839@nixpkgs.nixlore.dev>
In-Reply-To: <205887@nixpkgs.nixlore.dev>
References: <205887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205887#issuecomment-1350435839
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 `grpc` builds for me using the above command if i revert `a05f2f20537e07f6e8f0d7cdef450f0a41e401ae` ("grpc: build with `CMAKE_CXX_STANDARD=17`"), merged on 2022/12/08 as part of #198469

there's a [comment](https://github.com/NixOS/nixpkgs/pull/198469#issuecomment-1310667851) on that PR saying that this change would break aarch64 builds. @cpcloud what should we do here? we could hack a temporary fix that `CMAKE_CXX_STANDARD=17` is only passed for x86_64 builds, but maybe you know this area better than i?
