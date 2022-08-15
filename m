From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERROR: Could not find a version that satisfies the requirement packaging (from > ERROR: No matching distribution found for packaging
Date: Mon, 15 Aug 2022 10:07:26 +0000
Message-ID: <186352.c1214848030@nixpkgs.nixlore.dev>
In-Reply-To: <186352@nixpkgs.nixlore.dev>
References: <186352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186352#issuecomment-1214848030
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because `etils` depends on itself and this causes an infinite recursion. Next I get this error:
>
> ```
> error: builder for '/nix/store/h76j40mzmc0y2bcy50v4lqfigynn32pd-python3.9-ml_collections-0.1.1.drv' failed with exit code 1;
>        last 10 log lines:
>        > /nix/store/cnnykza37klyikkzb2dwjh1kbhvyhrc9-python3.9-setuptools-61.2.0/lib/python3.9/site-packages/setuptools/installer.py:27: SetuptoolsDeprecationWarning: setuptools.installer is deprecated. Requirements should be satisfied by a PEP 517 installer.
>        >   warnings.warn(
>        > WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580e4f0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
>        > WARNING: Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580e880>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
>        > WARNING: Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580eaf0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
>        > WARNING: Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580ed60>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
>        > WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff580ef10>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/mock/
>        > ERROR: Could not find a version that satisfies the requirement mock (from versions: none)
>        > ERROR: No matching distribution found for mock
>        > error: Command '['/nix/store/9xnq0r2a14s9qc5c27ppzq1p7j8wqx22-python3-3.9.13/bin/python3.9', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmp7cwx8pw6', '--quiet', 'mock']' returned non-zero exit status 1.
> ```
For this error you can add "mock" to the build inputs of ml-collections (and similarly if it complains about other packages).

For the infinite recusion, maybe you can patch the package to remove the circular dependency?

A bit like this:
https://github.com/nix-community/poetry2nix/blob/8b6239cf2ded121f8f3d570d2563d69f05d4208f/overrides/default.nix#L524
