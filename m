From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scalapack: add darwin support
Date: Fri, 12 Aug 2022 08:01:14 +0000
Message-ID: <186209.c1212839007@nixpkgs.nixlore.dev>
In-Reply-To: <186209@nixpkgs.nixlore.dev>
References: <186209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186209#issuecomment-1212839007
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push skips tests on x86 darwin. The tests that seem to be hanging are xslu and xsllt (out of 70 tests total). Both tests have several dozen successful runs; xsllt seems to just time out, whereas xslu gives this output (there are several dozen PASSED lines preceding this, omitted for brevity): 

```
WALL    13    13   2     1    1    2    2     0.48     0.00     0.00 PASSED
{    0,    0}:  On entry to PSGETRS parameter number    1 had an illegal value
{    1,    1}:  On entry to PSGETRS parameter number    1 had an illegal value
{    0,    1}:  On entry to PSGETRS parameter number    1 had an illegal value
{    1,    0}:  On entry to PSGETRS parameter number    1 had an illegal value
```

I've contacted some people about this to see if it's a known issue or not. Not familiar enough with nixpkgs norms to say whether this is sufficient to warrant the package being marked as broken on x86_64-darwin or not, since it *does* appear to build fine if the tests are skipped.
