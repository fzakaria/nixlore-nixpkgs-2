From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq.src can't be built on darwin (UTF-8 file names?)
Date: Sat, 04 Jun 2022 14:12:38 +0000
Message-ID: <176225.c1146620098@nixpkgs.nixlore.dev>
In-Reply-To: <176225@nixpkgs.nixlore.dev>
References: <176225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146620098
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess the mismatch happens because macos supports UTF-8 locales as is (and mossibly musl as well?). While `glibc` does not unless `glibcLocales` is pulled into unzip.

I think we have 2 routes:
- make `fetchzip` work on linux (and break a bunch of fixed-output derivations that contain UTF-8), should be a matter of pulling `glibcLocales` into `unzip`'s `setup.sh` hook (did not test yet).
- make `fetchzip` ASCII-only everywhere by using `unzip -U` in `unzip`'s `setup.sh`. It will start consistently mangle non-ASCII for everyone.
