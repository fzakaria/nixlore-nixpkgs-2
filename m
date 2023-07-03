From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix IlmImf test timeout
Date: Mon, 03 Jul 2023 06:18:41 +0000
Message-ID: <240660.c1617430226@nixpkgs.nixlore.dev>
In-Reply-To: <240660@nixpkgs.nixlore.dev>
References: <240660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240660#issuecomment-1617430226
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _ctest supports a custom timeout on its command line, and CMake supports passing custom arguments to ctest, so I think we could do something like `cmakeFlags = [ "-DCMAKE_CTEST_ARGUMENTS=--timeout=3600" ]`. Haven't had a chance to test it._

I did some tests with providing the timeout via `-DCMAKE_CTEST_ARGUMENTS` but couldn't make it work.

This does not work:
```
  cmakeFlags = [
    "-DCMAKE_CTEST_ARGUMENTS=--timeout=3600"
  ] ++ lib.optional stdenv.hostPlatform.isStatic "-DCMAKE_SKIP_RPATH=ON";

```
because ctest expects `--timeout` value space-separated e.g. `--timeout 3600`, *not* `--timeout=3600`.
In manual testing, running ctest with `ctest --timeout <seconds>` works as expected. However, with `ctest --timeout=<seconds>` the --timeout gets ignored.

I don't see a way to escape the space in `-DCMAKE_CTEST_ARGUMENTS=--timeout 3600` so that the timeout value would be properly handled by ctest.
