From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django-compressor: Enable more tests
Date: Sat, 27 Aug 2022 19:05:57 +0000
Message-ID: <186298.c1229247746@nixpkgs.nixlore.dev>
In-Reply-To: <186298@nixpkgs.nixlore.dev>
References: <186298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186298#issuecomment-1229247746
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 For the calmjs dependency I know tried to ran
```
  checkPhase = ''
    ${python.interpreter} -m unittest calmjs.tests.make_suite
  '';
```
At least I get
```
Ran 669 tests in 7.495s

FAILED (failures=8, skipped=1)
``` 
The 8 failing tests might depend on `npm` and `yarn`. They might not work because they require internet access too? 

I thought I could try the new `unittestCheckHook` because of the "unittest" referenced in the upstream documentation https://github.com/calmjs/calmjs#testing-the-installation but it will also run 0 tests.
