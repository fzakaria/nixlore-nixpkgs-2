From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiopvpc: init at 2.0.2
Date: Thu, 22 Apr 2021 22:15:43 +0000
Message-ID: <120266.rc618772169@nixpkgs.nixlore.dev>
In-Reply-To: <120266.patch.4ba87d85487b@nixpkgs.nixlore.dev>
References: <120266@nixpkgs.nixlore.dev> <120266.patch.4ba87d85487b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120266#discussion_r618772169
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiopvpc/default.nix b/pkgs/development/python-modules/aiopvpc/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    async-timeout
> +  ];
> +
> +  checkInputs = [
> +    pytest-asyncio
> +    pytest-timeout
> +    pytestCheckHook
> +  ];

```
=============================== warnings summary ===============================
tests/test_pvpc.py: 11 warnings
  /nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/python.py:172: PytestUnhandledCoroutineWarning: async def functions are not natively supported and have been skipped.
  You need to install a suitable plugin for your async framework, for example:
    - anyio
    - pytest-asyncio
    - pytest-tornasync
    - pytest-trio
    - pytest-twisted
    warnings.warn(PytestUnhandledCoroutineWarning(msg.format(nodeid)))

-- Docs: https://docs.pytest.org/en/stable/warnings.html
================== 1 passed, 14 skipped, 11 warnings in 0.47s ==================
```

That's a bit disappointing. Can you investigate, why it skips so many tests even with `pytest-asyncio`?
