From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytestCheckHook: add support for disabling arbitrary paths
Date: Mon, 15 Feb 2021 01:05:12 +0000
Message-ID: <113167.c778879337@nixpkgs.nixlore.dev>
In-Reply-To: <113167@nixpkgs.nixlore.dev>
References: <113167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113167#issuecomment-778879337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Printing $args for

```nix
  disabledTestPaths = [
    # don't bulk test all components
    "tests/components"
    # pyotp since v2.4.0 complains about the short mock keys, hass pins v2.3.0
    "tests/auth/mfa_modules/test_notify.py"
  ];
```
 
looks like this:

```
-m pytest -k "[...]" --ignore="tests/components" --ignore="tests/auth/mfa_modules/test_notify.py" -n 2 --dist loadfile tests [...]
```
