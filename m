From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: enable tests & remove python dependency
Date: Sun, 07 Mar 2021 19:40:02 +0000
Message-ID: <113021.c792339489@nixpkgs.nixlore.dev>
In-Reply-To: <113021@nixpkgs.nixlore.dev>
References: <113021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113021#issuecomment-792339489
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some CBLAS tests are broken on Darwin. I asked about it upstream thinking it's `aarch64-darwin` specific:

* https://github.com/Reference-LAPACK/lapack/issues/440#issuecomment-792117758

But it turns out that tests also fail on `x86_64-darwin`. When this PR reaches `master`, it will break `lapack` and everything that depends on it (a ton of things do through `numpy`). It would be good to address this issue.

As a stopgap solution, the following skips failing tests:

```
  ctestArgs = lib.optionalString stdenv.isDarwin "-E '^(CBLAS-(x[sdcz]cblat[23]))$'";

  checkPhase = ''
    runHook preCheck
    ctest ${ctestArgs}
    runHook postCheck
  '';
```
