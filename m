From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel is currently broken on Darwin
Date: Wed, 29 Jul 2020 00:28:06 +0000
Message-ID: <93787.c665362108@nixpkgs.nixlore.dev>
In-Reply-To: <93787@nixpkgs.nixlore.dev>
References: <93787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93787#issuecomment-665362108
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried several different iterations, I'm unsure how to fix this. Anyone else would like to take a stab at this?

Things I've tried:
- Adding clang to the buildInputs, nativeBuildInputs and propagatedBuildInputs. This was a long shot but gave it a try anyway.
- Exported the `NIX_CXXSTDLIB_COMPILE` and `NIX_CXXSTDLIB_LINK`.
- Added `-Wl,-stdlib=libc++` to the `build --linkopt` and `build --host_linkopt` of the bazelrc construction at line 421.
- Added various files in `${stdenv.cc}/nix-support` to NIX_LDFLAGS and NIX_CFLAGS_COMPILE

I also compared the NIX_LDFLAGS and NIX_CFLAGS_COMPILE between the working version and HEAD, I did not find anything different.
