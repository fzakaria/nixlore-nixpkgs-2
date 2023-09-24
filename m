From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.6.2 -> 3.7.2
Date: Sun, 24 Sep 2023 13:13:06 +0000
Message-ID: <244713.c1732567915@nixpkgs.nixlore.dev>
In-Reply-To: <244713@nixpkgs.nixlore.dev>
References: <244713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244713#issuecomment-1732567915
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says e81936d59edde7c2e40980a59d1ccdf8bbebbaef `libarchive: 3.6.2 -> 3.7.2` broke `pkgsi686Linux.libarchive` on `staging` as:

```
Failing tests:
  522: test_write_filter_zstd (202 failures)
```

Upstream already fixed it. Proposed `nixpkgs` backport as https://github.com/NixOS/nixpkgs/pull/257080
