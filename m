From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Tue, 13 Jul 2021 17:36:16 +0000
Message-ID: <130012.c879273957@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-879273957
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was actually a bit of a PEBKAC – the tests were failing because some temporary files they created escaped the designated temporary directory (rebar3 doesn't seem to recognise `TMPDIR` envvar) and I didn't realise that was the case. 

Upstream seems conducive to teaching `rebar_file_utils:system_tmpdir/1` about `TMPDIR`, so I'm not sure how much of value this PR brings.
