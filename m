From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 14:18:36 +0000
Message-ID: <105439.c770890496@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770890496
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This probably means that somewhere inside the bazel build, there are still some calls to the platform tools (xcrun somewhere?) instead of the nix provided clang, I guess.

Indeed bazel may still be picking up xcrun from the host sometimes. There are nix patches around that already https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-764963717 but they don't cover all `xcrun` occurrences in bazel code https://github.com/bazelbuild/bazel/search?q=xcrun&type=code . We could try to override it more
