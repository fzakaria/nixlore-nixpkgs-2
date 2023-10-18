From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.buildPython*: allow overriding of the stdenv
Date: Wed, 18 Oct 2023 18:38:08 +0000
Message-ID: <173411.r1685846708@nixpkgs.nixlore.dev>
In-Reply-To: <173411@nixpkgs.nixlore.dev>
References: <173411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173411#pullrequestreview-1685846708
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not entirely sure what "breaking" cross would mean in this context.

I rebased this PR on 12bdeb01ff9e2d3917e6a44037ed7df6e6c3df9d and then ran some cross builds of the Coverage Python package, which includes a C extension (if that's the correct terminology). (Numpy was too big for some quick tests. It requires a cross GFortran, which is not cached.) This is on an x86_64-linux.

# Cross without overriding stdenv

`pkgsCross.aarch64-multiplatform.python3Packages.coverage`:
```
$ file -b /nix/store/k5cysvrkgfcpif713a6xa2rx1d5pwyi1-python3.10-coverage-7.2.1-aarch64-unknown-linux-gnu/lib/python3.10/site-packages/coverage/tracer.cpython-310-aarch64-linux-gnu.so 
ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, not stripped
```

# Cross overriding stdenv to use Clang

`pkgsCross.aarch64-multiplatform.python3Packages.coverage.overridePythonAttrs (_: { stdenv = pkgsCross.aarch64-multiplatform.clangStdenv; })`:

```
$ file -b /nix/store/4n6rzmdsps2587sip62wnfjchaaxw15g-python3.10-coverage-7.2.1-aarch64-unknown-linux-gnu/lib/python3.10/site-packages/coverage/tracer.cpython-310-aarch64-linux-gnu.so
ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, not stripped
```

# Cross overriding with a non-cross stdenv

This is the only scenario in which you could claim cross is "broken."
By explicitly passing a non-cross stdenv, which is then indiscriminately used to compile C bits, the resulting objects are indeed non-cross-compiled.
I do not agree this should be considered broken, but, it might catch someone by surprise at first.

`pkgsCross.aarch64-multiplatform.python3Packages.coverage.overridePythonAttrs (_: { stdenv = clangStdenv; })`:
```
$ file -b /nix/store/m2pm702mnmjakhqhdp60cn0p49p43rdl-python3.10-coverage-7.2.1/lib/python3.10/site-packages/coverage/tracer.cpython-310-aarch64-linux-gnu.so 
ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
```

P.S.: Fairly eager to get this merged because it allows us to fix pybind11 when building with Clang 16. I'm not sure how often master is merged to staging during a release window so might this require targeting at staging instead?

Reviewed-by: toonn <toonn@users.noreply.github.com>
