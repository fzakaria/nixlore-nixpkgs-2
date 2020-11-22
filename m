From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 3.7.12 -> 4.0
Date: Sun, 22 Nov 2020 02:17:43 +0000
Message-ID: <104425.c731671594@nixpkgs.nixlore.dev>
In-Reply-To: <104425@nixpkgs.nixlore.dev>
References: <104425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104425#issuecomment-731671594
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's definitely better - `test.upgrade` is passing now. Failures are now:
```
The following tests FAILED:
          3 - test.nocpp2 (Failed)
          9 - test.debug_prefix_map (Failed)
         28 - test.modules (Failed)
```
nocpp2 and modules seem to have the same failure as before, debug_prefix_map is using the HOST_OS_APPLE path and I guess our xcrun doesn't have dwarfdump.
So if we can force `debug_prefix_map` to use `${binutils.bintools}/bin/objdump -W` like before I think it will work too.
