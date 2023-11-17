From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Fri, 17 Nov 2023 20:01:53 +0000
Message-ID: <247766.c1817015959@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1817015959
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/48d0vhs7m5vi13d2lgh676gavpa9acjs-libwacom-2.7.0.drv' failed with exit code 1;
>        last 10 log lines:
>        > Expected Fail:      0
>        > Fail:               0
>        > Unexpected Pass:    0
>        > Skipped:            1
>        > Timeout:            1
> ```

That looks like libwacom test timed out, probably because you were building too much stuff at the same time, which some tests do not like. You can try again.

If it continues to fail, you can try to build the offending derivation alone with `nix-build https://github.com/NixOS/nixpkgs/archive/gnome.tar.gz -A libwacom`, or reduce the number of concurrent Nix builds.
