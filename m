From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_libgudev:_237_=E2=86=92_238?=
Date: Thu, 13 Jul 2023 05:32:27 +0000
Message-ID: <241939.c1633573746@nixpkgs.nixlore.dev>
In-Reply-To: <241939@nixpkgs.nixlore.dev>
References: <241939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241939#issuecomment-1633573746
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says commit eafa5c93d9cc7778207851f0929592c6039f72d1 `libgudev: 237 → 238` broke `upower` test:

```
$ nix build --no-link -f. -L upower
...
upower> Summary of Failures:
upower> 29/58 Tests.test_hidpp_touchpad                                  FAIL            0.49s   exit status 1
upower> 32/58 Tests.test_hidpp_touchpad_race                             FAIL            0.74s   exit status 1
```
