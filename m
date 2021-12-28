From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: support aarch64-linux
Date: Tue, 28 Dec 2021 03:29:10 +0000
Message-ID: <152277.c1001850126@nixpkgs.nixlore.dev>
In-Reply-To: <152277@nixpkgs.nixlore.dev>
References: <152277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152277#issuecomment-1001850126
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a good understanding of either Crystal's or Alpine's build processes.

Here's Alpine's script that does the build: https://git.alpinelinux.org/aports/tree/community/crystal/APKBUILD

It looks like during their build, they download the previous version (`_bootver`) for use during compilation. Then, then upload a statically linked build of the  current version to their server (in `snapshot()`) for use in the next version.

Some extra context:
Upstream does not provide aarch64-linux binaries: https://github.com/crystal-lang/crystal/issues/8401
Provenance of the Alpine builds: https://github.com/crystal-lang/crystal/issues/5689
