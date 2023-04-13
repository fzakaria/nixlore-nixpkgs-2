From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Thu, 13 Apr 2023 16:11:24 +0000
Message-ID: <201027.c1507233716@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1507233716
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something that may be worth looking into is if the artifacts are actually stable respective to the engine version. The [URL](https://github.com/flutter/flutter/blob/3.7.11/packages/flutter_tools/lib/src/cache.dart#L894) includes the version string.

Our non-determinism so far has come from hashing the artifacts alongside the package cache, but we could maintain a list of hashes for each artifact, updating it with each engine update, and then package each individual artifact in its own fixed-output derivation.
