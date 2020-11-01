From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.scipy: segmentation fault when running tests
Date: Sun, 01 Nov 2020 13:26:32 +0000
Message-ID: <92458.c720088035@nixpkgs.nixlore.dev>
In-Reply-To: <92458@nixpkgs.nixlore.dev>
References: <92458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92458#issuecomment-720088035
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  nixpkgs ?  import (builtins.fetchGit {
    url = "https://github.com/nixos/nixpkgs/";

    #
    # Commit hash for nixos-unstable
    # `git ls-remote https://github.com/nixos/nixpkgs-channels nixos-unstable`
    ref = "refs/heads/staging";
    #rev = "3b4cd4f4dacd7db4011e88d819a1ae5acc3f3aff";
    rev = "5219a3ade1939470f2965ad4d80c87f7fb33db3e";

    #
    # Commit hash for nixos-20.03
    # `git ls-remote https://github.com/nixos/nixpkgs-channels nixos-20.03`
    #name = "nixos-20.03-2020-07-06";
    #ref = "refs/heads/nixos-20.03";
    #rev = "afa9ca61924f05aacfe495a7ad0fd84709d236cc";
  }) {}
}:

with nixpkgs;

let
  python = python36;
  python-with-base-packages = python.withPackages(ps: with ps; [
    # the following packages are related to the dependencies of your python
    # project.
    # In this particular example the python modules listed in the
    # requirements.txt require the following packages to be installed locally
    # in order to compile any binary extensions they may require.
    #

    scipy
  ]);

in mkShell {

  buildInputs = [
    python-with-base-packages
    python3Packages.venvShellHook
  ];

  shellHook = ''
    # set SOURCE_DATE_EPOCH so that we can use python wheels
    SOURCE_DATE_EPOCH=$(date +%s)
    venvShellHook
  '';
}
```

builds for me
