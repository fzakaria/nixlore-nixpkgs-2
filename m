From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Tue, 03 Nov 2020 16:10:57 +0000
Message-ID: <101786.c721225439@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-721225439
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure the performance decrease is caused by mismatching clang versions.

PGO builds are disabled in Ubuntu bionic-dev, the commit message says this was done because `the upstream profile data is not compatible with the version of clang used to build chromium`. [Source](https://bazaar.launchpad.net/~chromium-team/chromium-browser/bionic-dev/revision/1580)
We are using clang 11, while upstream chromium uses clang 12. [Source](https://source.chromium.org/chromium/chromium/src/+/refs/tags/86.0.4240.111:tools/clang/scripts/update.py;l=45)

Building with mismatched profile data would normally cause compiler errors, but this is disabled in the Chromium build files. [Source](https://source.chromium.org/chromium/chromium/src/+/master:build/config/compiler/pgo/BUILD.gn;l=76)
