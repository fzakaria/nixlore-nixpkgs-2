From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 11 Nov 2022 21:49:44 +0000
Message-ID: <170215.c1312217063@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1312217063
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest bump of `libopenmpt` seems to not build with this PR.  Libopenmpt has multiple distribution tarball "flavors"; the flavor that nixpkgs uses vendors its own copy of `nlohmann_json`, and that vendored copy seems to be missing `to_chars(__ieee128float)`.  Weirdly, our own `nlohmann_json` builds without problems, even when rolled back to the exact version that libopenmpt vendors.  Clearly libopenmpt is doing something strange to their vendored `nlohmann_json`, but I haven't had a chance to track down the exact cause.  In the meantime I simply disabled libopenmpt support in the few packages I use that link to it.

Everything else (my full workstation environment, minus web browsers) still works fine after rebasing on a2a777538d971c6b01c6e54af89ddd6567c055e8, which is a good sign.
