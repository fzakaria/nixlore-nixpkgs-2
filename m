From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmonad: put the correct xmonad binary in PATH
Date: Sat, 10 Oct 2020 19:16:02 +0000
Message-ID: <100141.c706598033@nixpkgs.nixlore.dev>
In-Reply-To: <100141@nixpkgs.nixlore.dev>
References: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141#issuecomment-706598033
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I finally found machine with working `qemu`. The test won't work as is, essentially because it tests precisely the old behavior (which makes me think that somebody wanted it?). Using the standard `xmonad` entry point fails because that makes wrong assumptions about the binary name, using `launch` would require reimplementing some logic from the `xmonad` module, which I would rather not do for a simple test.

Actually my favorite solution for this problem would be to just drop that part of the test. Maybe have a second test that actually tests the code path without custom `config`.
