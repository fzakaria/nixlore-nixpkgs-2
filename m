From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 19:21:04 +0000
Message-ID: <119628.rc615074400@nixpkgs.nixlore.dev>
In-Reply-To: <119628.patch.3c80ccae5761@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.patch.3c80ccae5761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r615074400
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmartthings/default.nix b/pkgs/development/python-modules/pysmartthings/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, aiohttp
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pysmartthings";
> +  version = "0.7.6";
> +
> +  src = fetchPypi {

Switch to the source from GitHub. Check `test-requirements.txt` for the needed inputs.
```bash
Check whether the following modules can be imported: pysmartthings
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you may want sudo's -H flag.
WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff61dd520>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/tox/
WARNING: Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff61dd370>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/tox/
WARNING: Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff61dd4f0>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/tox/
WARNING: Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff61ddc10>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/tox/
WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff61dda60>: Failed to establish a new connection: [Errno -2] Name or service not known')': /simple/tox/
ERROR: Could not find a version that satisfies the requirement tox<4.0.0,>=3.5.0
ERROR: No matching distribution found for tox<4.0.0,>=3.5.0
[...]
```
