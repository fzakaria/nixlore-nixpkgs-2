From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Wed, 24 Jun 2020 08:59:37 +0000
Message-ID: <91347.c648692990@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#issuecomment-648692990
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit after this change it will behave like the standard go release, in that it will look in your PATH for `clang` on mac, and `gcc` on Linux.

#90592 is a bit of a hack because it always provides the frameworks instead of counting on the environment to do so. That change wasn't needed for nix-shell, but it did provide extra arguments to the compiler when they weren't needed (because Nix's shell hooks pass those on).
