From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk_11_0: add Security dependency on xpc
Date: Tue, 17 Jan 2023 21:18:36 +0000
Message-ID: <207123.c1386063470@nixpkgs.nixlore.dev>
In-Reply-To: <207123@nixpkgs.nixlore.dev>
References: <207123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207123#issuecomment-1386063470
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to bring this up again. In the macOS 11 SDK, the xpc package contains only headers, and those same headers are already part of libsystem / stdenv. So I believe this shouldn't change anything?

I tried builds of `bazel-watcher` and `bazel_6` on aarch64-darwin, using current staging with this change reverted, and both work.

The issue I have is that this is introducing two sets of xpc headers in include paths, and that's an error for Swift modules.
