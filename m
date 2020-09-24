From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pure-python-adb,adb-shell,androidtv}: init
Date: Thu, 24 Sep 2020 14:03:55 +0000
Message-ID: <98452.rc494346884@nixpkgs.nixlore.dev>
In-Reply-To: <98452.patch.ce18187e34b0@nixpkgs.nixlore.dev>
References: <98452@nixpkgs.nixlore.dev> <98452.patch.ce18187e34b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98452#discussion_r494346884
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-shell/default.nix b/pkgs/development/python-modules/adb-shell/default.nix
> @@ -0,0 +1,31 @@
> +{ aiofiles, buildPythonPackage, cryptography, fetchFromGitHub, isPy3k, lib
> +, libusb1, mock, pyasn1, python, pycryptodome, rsa }:
> +
> +buildPythonPackage rec {
> +  pname = "adb-shell";
> +  version = "0.2.2";
> +

The tests fail on Python 2.7, so let's disable it for that version.

```
builder for '/nix/store/1fshwl0k0yz59rbwvdj0rlk0hkz6mx38-python2.7-adb-shell-0.2.2.drv' failed with exit code 1; last 10 log lines:
      async def test_adb_connection_error(self):
          ^
  SyntaxError: invalid syntax
  
  
  ----------------------------------------------------------------------
  Ran 66 tests in 4.088s
  
  FAILED (errors=2)
  builder for '/nix/store/1fshwl0k0yz59rbwvdj0rlk0hkz6mx38-python2.7-adb-shell-0.2.2.drv' failed with exit code 1
cannot build derivation '/nix/store/mjqwh7j0h2qin8f4qhwgivwwkabz0iqg-env.drv': 1 dependencies couldn't be built
[8 built (1 failed), 45 copied (96.3 MiB), 23.6 MiB DL]
error: build of '/nix/store/mjqwh7j0h2qin8f4qhwgivwwkabz0iqg-env.drv' failed
```
