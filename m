From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.invocations: init at 2.6.0
Date: Sun, 27 Mar 2022 20:35:45 +0000
Message-ID: <165911.c1080014161@nixpkgs.nixlore.dev>
In-Reply-To: <165911@nixpkgs.nixlore.dev>
References: <165911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165911#issuecomment-1080014161
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re the test suite for `releases`: Yeah, it appears that they do have a `tests/` directory, but I'm not able to get it to run the tests in any conventional way. There's a bug report for this upstream here: https://github.com/bitprophet/releases/issues/95.

I opened an issue for the invocations test suite here: https://github.com/pyinvoke/invocations/issues/29. It appears to be bc the pytest version in nixpkgs is too recent for invocations, but they also don't specify any version constraints in the dev requirements here: https://github.com/pyinvoke/invocations/blob/main/dev-requirements.txt. And I wasn't able to find any other versions of pytest in nixpkgs to try running on.

For posterity's sake here's my attempt at getting the invocations test suite to run:
```nix
  checkInputs = [ invoke mock pytest pytest-relaxed ];
  # See https://github.com/pyinvoke/invocations/issues/25 and https://github.com/pyinvoke/invocations/issues/29.
  checkPhase = ''
    inv test
    inv integration
  '';
```
