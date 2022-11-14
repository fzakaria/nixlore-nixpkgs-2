From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Mon, 14 Nov 2022 20:27:57 +0000
Message-ID: <196817.c1314339662@nixpkgs.nixlore.dev>
In-Reply-To: <196817@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#issuecomment-1314339662
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [2022.11.14](https://github.com/bottlesdevs/Bottles/releases/tag/2022.11.14) dropped today

The new Bottles' version requires a new dependency, `vkbasalt-cli`. I'd say "one thing at a time", and update to 2022.11.14 with a later PR.

I made in the meantime an untested derivation of `vkbasalt-cli`, for later use (it seems the program uses hardcoded paths, so it definitely won't work):

EDIT: I looked into it a little more. I think that `vkBasalt` needs somewhat of a rework. [Other than needing to be renamed to `vkbasalt` (lowercase)](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming), `vkbasalt-cli` is trying to look for a file named `vkBasalt.conf`, which is nowhere to be found, meaning I can change absolute paths to relative paths all I want, the file it's looking for isn't there.

  Expand
```nix
{ lib
, python3Packages
, fetchFromGitLab
#, meson
#, ninja
}:

python3Packages.buildPythonApplication rec {
  pname = "vkbasalt-cli";
  version = "3.1.0";

  src = fetchFromGitLab {
    owner = "TheEvilSkeleton";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-hYqpa0y5jpwbJ8/rwEc2WDrcBeYcfocnNT6YqBeEwYw=";
  };

  nativeBuildInputs = [ ];

  propagatedBuildInputs = [ ];

  pythonImportsCheck = [ "vkbasalt.lib" ];

  meta = with lib; {
    description = "Command-line utility for vkBasalt";
    homepage = "https://gitlab.com/TheEvilSkeleton/vkbasalt-cli";
    license = licenses.lgpl3Only;
    maintainers = with maintainers; [  ];
  };
}
```
EDIT: This doesn't launch properly:
```
Traceback (most recent call last):
  File "/nix/store/mcfwjhdbq7mhi2a21lzwqpk7gglhhi7c-vkbasalt-cli-3.1.0/bin/.vkbasalt-wrapped", line 9, in <module>
    sys.exit(cli())
TypeError: 'module' object is not callable
```
I think the cause is that `vkbasalt.in` is supposed to be:
```python
if __name__ == '__main__':
    from vkbasalt import cli
    sys.exit(cli.main(sys.argv))
```
Instead, `.vkbasalt-wrapped` is:
```python
from vkbasalt import cli
if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])
    sys.exit(cli()) # Here
```If I try to build with Meson/Ninja instead (with `format = "other"), this error doesn't occur, but for some reason it can't import the libraries. Don't know why.
