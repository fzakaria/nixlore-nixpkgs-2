From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterthemes: init at 0.20.0
Date: Tue, 21 Feb 2023 06:24:33 +0000
Message-ID: <217441.c1437920935@nixpkgs.nixlore.dev>
In-Reply-To: <217441@nixpkgs.nixlore.dev>
References: <217441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217441#issuecomment-1437920935
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I do `doCheck = true;` in `lesscpy`, I'm getting
```
error: builder for '/nix/store/l8sa7k7qc6s7j1qycwmwjyy82zqyq80x-python3.10-lesscpy-0.15.1.drv' failed with exit code 1;
       last 10 log lines:
       >   warnings.warn(
       > WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
       > WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57b48e0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/tox/
```
(the last warning repeats multiple times)
and the last is
```
       > WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57b5270>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/tox/
       > ERROR: Could not find a version that satisfies the requirement tox (from versions: none)
       > ERROR: No matching distribution found for tox
       > error: Command '['/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/bin/python3.10', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmplldd8w_g', '--quiet', 'tox']' returned non-zero exit status 1.
```
Does it have to be fixed?
