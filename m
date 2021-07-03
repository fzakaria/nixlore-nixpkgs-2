From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] [staging] python3: 3.8 -> 3.9
Date: Sat, 03 Jul 2021 23:14:56 +0000
Message-ID: <128634.rc663420247@nixpkgs.nixlore.dev>
In-Reply-To: <128634.patch.dfd233ce45c0@nixpkgs.nixlore.dev>
References: <128634@nixpkgs.nixlore.dev> <128634.patch.dfd233ce45c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128634#discussion_r663420247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrees/default.nix b/pkgs/development/python-modules/btrees/default.nix
> @@ -5,27 +5,44 @@
> [...]
> +
> +  checkInputs = [
> +    zope_testrunner
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    python -m zope.testrunner --test-path=src --auto-color --auto-progress

```suggestion
    ${python.interpreter} -m zope.testrunner --test-path=src --auto-color --auto-progress
```
