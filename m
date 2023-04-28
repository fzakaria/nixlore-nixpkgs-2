From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Fri, 28 Apr 2023 15:09:35 +0000
Message-ID: <120220.c1527713143@nixpkgs.nixlore.dev>
In-Reply-To: <120220@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#issuecomment-1527713143
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Python version mismatch in 'python3.10-xpybutil-0.0.6':

The Python derivation 'python3.10-xpybutil-0.0.6' depends on a Python derivation
named 'python3.9-i3ipc-2.2.1', but the two derivations use different versions
of Python:

    'python3.10-xpybutil-0.0.6' uses /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10
        'python3.9-i3ipc-2.2.1' uses /nix/store/v7h4276ij0sj48qwrf4g4cm3pfc86mmw-python3-3.9.16

Possible solutions:

  * If 'python3.9-i3ipc-2.2.1' is a Python library, change the reference to i3ipc
    in the propagatedBuildInputs of 'python3.10-xpybutil-0.0.6' to use a i3ipc built from the same
    version of Python

  * If 'python3.9-i3ipc-2.2.1' is used as a tool during the build, move the reference to
    i3ipc in 'python3.10-xpybutil-0.0.6' from propagatedBuildInputs to nativeBuildInputs

  * If 'python3.9-i3ipc-2.2.1' provides executables that are called at run time, pass its
    bin path to makeWrapperArgs:

        makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ i3ipc ] }" ];
```
