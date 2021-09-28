From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromedriver: add dbus to libraries, correct LD_LIBRARY_PATH wrapping
Date: Tue, 28 Sep 2021 11:18:19 +0000
Message-ID: <139723.c929094480@nixpkgs.nixlore.dev>
In-Reply-To: <139723@nixpkgs.nixlore.dev>
References: <139723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139723#issuecomment-929094480
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, a couple of questions:
1. Should I add a test to check that `chromedriver` runs (essentially copy-pasting from [the manual](https://nixos.org/manual/nixpkgs/stable/#sec-package-tests)), to avoid similar accidents in the future?
2. The resulting wrapper script includes the original `LD_LIBRARY_PATH` twice (the new value ends with `:$LD_LIBRARY_PATH'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH`), so it seems that the explicit reference to `$LD_LIBRARY_PATH` in `wrapProgram` invocation is redundant; should I remove it while I’m here?

If there are no obvious downsides to these changes that I’m oblivious to, should they go into this PR or separate ones?
