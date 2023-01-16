From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.httpie: re-enable tests
Date: Mon, 16 Jan 2023 16:17:08 +0000
Message-ID: <210996.c1384275254@nixpkgs.nixlore.dev>
In-Reply-To: <210996@nixpkgs.nixlore.dev>
References: <210996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210996#issuecomment-1384275254
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so `python311Packages.ephemeral-port-reserve` doesn’t even build (or more precisely fails tests) on current `nixpkgs-unstable`, it only works only on `master`. And yes, this looks like independent 3.11-induced breakage. The first four failures (in `test_cli.py` and `test_output.py`) I think are due to the [changes to `enum.Enum.__format__`][1]; the one in `test_plugins_cli.py` is a genuine failure I’m not sure about; the final three in `test_sessions.py` are because the cookies in the mock response aren’t ordered the way the test expects (?).

Should I just disable these on ≥ 3.11 and let upstream sort it out? FWIW, the prerequisites on 3.12 seem quite broken for now.

[1]: https://docs.python.org/3/whatsnew/3.11.html#enum
