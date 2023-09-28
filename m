From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.readmdict: init at 0.1.1
Date: Thu, 28 Sep 2023 09:17:36 +0000
Message-ID: <257437.rc1339801387@nixpkgs.nixlore.dev>
In-Reply-To: <257437.rc1339307989@nixpkgs.nixlore.dev>
References: <257437@nixpkgs.nixlore.dev> <257437.rc1339307989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257437#discussion_r1339801387
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readmdict/default.nix b/pkgs/development/python-modules/readmdict/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    python-lzo
> +  ];
> +

The runner can't find any tests:

```
python3.10-readmdict> Executing pytestCheckPhase
python3.10-readmdict> ============================= test session starts ==============================
python3.10-readmdict> platform linux -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
python3.10-readmdict> rootdir: /build/readmdict-0.1.1
python3.10-readmdict> collected 0 items
python3.10-readmdict> ============================ no tests ran in 0.00s =============================
python3.10-readmdict> /nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/vascw48f6bm1r0nm8dvjyxi9wkjzh7h6-python3.10-readmdict-0.1.1.drv' failed with exit code 5;
       last 10 log lines:
       > Check whether the following modules can be imported: readmdict
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
       > rootdir: /build/readmdict-0.1.1
       > collected 0 items
       >
       > ============================ no tests ran in 0.00s =============================
       > /nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/vascw48f6bm1r0nm8dvjyxi9wkjzh7h6-python3.10-readmdict-0.1.1.drv'.
```

[There is one](https://github.com/ffreemt/readmdict/blob/967d91427174a38104d03354bec58345cf78d7f4/tests/test_version.py), however, but it just checks the version.
