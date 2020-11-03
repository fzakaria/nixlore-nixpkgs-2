From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Tue, 03 Nov 2020 17:50:36 +0000
Message-ID: <101786.c721283171@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-721283171
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK network access is disabled during Nix builds.
What we could do is add the clang tarball to the update script and fetch it using fetchurl, the relevant data is inside [tools/clang/scripts/update.py](https://source.chromium.org/chromium/chromium/src/+/refs/tags/86.0.4240.111:tools/clang/scripts/update.py;l=41).
The DL link for 86.0.4240.111 would be https://commondatastorage.googleapis.com/chromium-browser-clang/Linux_x64/clang-llvmorg-12-init-3492-ga1caa302-1.tgz .

I just don't know how we'd get the binaries to run, can `autoPatchelf` be used for this?
