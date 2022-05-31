From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [22.05] backport python39Packages.numba-scipy: update stale substituteInPlace
Date: Tue, 31 May 2022 23:03:23 +0000
Message-ID: <175286.c1142717058@nixpkgs.nixlore.dev>
In-Reply-To: <175286@nixpkgs.nixlore.dev>
References: <175286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175286#issuecomment-1142717058
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### python310.pkgs.arviz

##### Before

```
error: numba-0.55.1 not supported for interpreter python3.10
```

##### Now

SIGILL, probably related to my builder.... nvm

```
error: builder for '/nix/store/dpfsyawij8gxysjjcg7h2c1lckprbqpd-python3.10-arviz-0.12.1.drv' failed with exit code 1;
       last 10 log lines:
       > running install tests
       > no Makefile or custom installCheckPhase, doing nothing
       > pythonCatchConflictsPhase
       > pythonRemoveBinBytecodePhase
       > pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: arviz
       > Matplotlib created a temporary config/cache directory at /build/matplotlib-dr1pk2zu because the default path (/homeless-shelter/.config/matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
       > /nix/store/acjcrvqk7cz8690jh0chz6jbi2znlyx9-python-imports-check-hook.sh/nix-support/setup-hook: line 9:   422 Illegal instruction     (core dumped) /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
       > builder for '/nix/store/dpfsyawij8gxysjjcg7h2c1lckprbqpd-python3.10-arviz-0.12.1.drv' failed with exit code 132
       For full logs, run 'nix log /nix/store/dpfsyawij8gxysjjcg7h2c1lckprbqpd-python3.10-arviz-0.12.1.drv'.
```
