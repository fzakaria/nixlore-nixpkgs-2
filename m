From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: init at 0.8.0.0
Date: Fri, 04 Nov 2022 02:44:42 +0000
Message-ID: <199442.c1302885768@nixpkgs.nixlore.dev>
In-Reply-To: <199442@nixpkgs.nixlore.dev>
References: <199442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199442#issuecomment-1302885768
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing it on M1:

```
❯ nix run github:maralorn/nixpkgs/emanote#emanote
error: builder for '/nix/store/wsf1bmysn8prwd03b2263nn4s71ix99x-http2-3.0.3.drv' failed with exit code 1;
       last 10 log lines:
       >
       > Frame
       >   decodeFrame and encodeFrame
       >     decodes test cases well
       >
       > Finished in 0.0403 seconds
       > 1 example, 0 failures
       > Test suite frame: PASS
       > Test suite logged to: dist/test/http2-3.0.3-frame.log
       > 2 of 3 test suites (2 of 3 test cases) passed.
       For full logs, run 'nix log /nix/store/wsf1bmysn8prwd03b2263nn4s71ix99x-http2-3.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/sn2kc7kkiwjl83n3mc48j67zm34gchr2-wai-extra-3.1.12.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fx4rfbx0crmhvgfdzrv99v0s244ghywn-warp-3.3.21.drv' failed to build
error: 1 dependencies of derivation '/nix/store/js9fr96irvg7lvrfdsphgx4nfjqpgfsd-ema-0.8.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g3mw262bz6675qww3iij528ghln9k807-emanote-0.8.0.0.drv' failed to build
```

I thought `dontCheck` on http2 is required [only in ghc92](https://github.com/EmaApps/ema/blob/master/flake.nix#L56).
