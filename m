From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: store dist (wheel/sdist) in dist output
Date: Fri, 09 Sep 2022 12:47:57 +0000
Message-ID: <190487.c1241935415@nixpkgs.nixlore.dev>
In-Reply-To: <190487@nixpkgs.nixlore.dev>
References: <190487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190487#issuecomment-1241935415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is often an error log in the output like for py:

```
Check whether the following modules can be imported: iniconfig
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
patching script interpreter paths in /nix/store/kk2xcy6y89586r8qwy80x6snbs41x05z-python3.10-py-1.11.0
checking for references to /build/ in /nix/store/kk2xcy6y89586r8qwy80x6snbs41x05z-python3.10-py-1.11.0...
find: ‘/nix/store/hp1fdmx4ff9irrysasl2q8phxiz9w897-python3.10-py-1.11.0-dist’: No such file or directory
strip is /nix/store/n95cd4q1dqzdvsiy1hmrkx9shwi3n4sh-gcc-wrapper-11.3.0/bin/strip
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: py
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
```

and the build fails because two of the ofborg evaluators run out of inodes:

```
error: creating file '/nix/store/b9l6z3w0rnlfgs8adc5imgg6vwdbz4rl-source/tls/s2n_client_cert.c': No space left on device
```

@ofbrog eval
