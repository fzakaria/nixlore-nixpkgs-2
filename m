From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Thu, 29 Sep 2022 18:18:45 +0000
Message-ID: <189977.c1262648743@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1262648743
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed builds on Linux had the Swift compiler in rpath, and fixed it. This fix also produces paths to `$lib` in the output of `swift -frontend -print-target-info`. On Linux, `$out` is now ~800MB, while `$lib` is ~200MB.

There are more gains to be made in the `$lib` closure, but I hope we can fix those later, and not block this PR too long.

I pushed binaries of a `x86_64-linux` build of a3cc6c1 to Cachix, to hopefully help review:
- https://app.cachix.org/cache/stephank
- Swift: /nix/store/fcidx377livn242mayq0f1w5nz6c0kyz-swift-wrapper-5.7
- SwiftPM: /nix/store/dv2yf9na48ab0gbwc06n27hay1jh67ff-swiftpm-5.7
- SourceKit-LSP: /nix/store/fgspwy6wjfrcb7hvs9vwarx0n3gnxwnl-sourcekit-lsp-5.7
