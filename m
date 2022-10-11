From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libical: 3.0.14 -> 3.0.15
Date: Tue, 11 Oct 2022 19:06:37 +0000
Message-ID: <194981.c1275149275@nixpkgs.nixlore.dev>
In-Reply-To: <194981@nixpkgs.nixlore.dev>
References: <194981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194981#issuecomment-1275149275
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that e903932306865715f0863fd9d5d975e8c9b0cae3 `libical: 3.0.14 -> 3.0.15` broke building of `pkgsi686Linux.libical` in `staging`:

```
$ nix build --no-link -f. -L pkgsi686Linux.libical
...
libical> 98% tests passed, 1 tests failed out of 55
libical> Total Test time (real) =   4.85 sec
libical> The following tests FAILED:
libical>          1 - regression (Failed)
libical> Errors while running CTest
```
