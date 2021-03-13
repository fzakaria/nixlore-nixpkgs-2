From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xmldiff: init at 2.4
Date: Sat, 13 Mar 2021 07:55:00 +0000
Message-ID: <116091.c797887698@nixpkgs.nixlore.dev>
In-Reply-To: <116091@nixpkgs.nixlore.dev>
References: <116091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116091#issuecomment-797887698
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does `nixpkgs-hammering` come to this conclusion? I checked for tests being run and something is definitely happening:

```
$ nix-build -K -A python38Packages.xmldiff --check
[...]
Executing setuptoolsCheckPhase
running test
[...]
Ran 114 tests in 0.609s

OK
Finished executing setuptoolsCheckPhase
$ nix-build -K -A python39Packages.xmldiff --check
Executing setuptoolsCheckPhase
running test
[...]
Ran 114 tests in 0.600s

OK
Finished executing setuptoolsCheckPhase
```

EDIT: Ah I see, https://github.com/jtojnar/nixpkgs-hammering/pull/90 . Added `  checkInputs = [ pytestCheckHook ];`.
