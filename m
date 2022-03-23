From: "mhuesch" <mhuesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser.aarch64-linux broken due to pyqt5 not building the correct wheel
Date: Wed, 23 Mar 2022 02:57:30 +0000
Message-ID: <163589.c1075863546@nixpkgs.nixlore.dev>
In-Reply-To: <163589@nixpkgs.nixlore.dev>
References: <163589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163589#issuecomment-1075863546
X-GitHub-Login: mhuesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also encountering the same issue.

I am not building qutebrowser and am not sure what depends on PyQt in my case, but seems like PyQt is the issue.

Error message, which seems to be the same as OP (python 3.9 / 3.6 mismatch):

```
[1/0/12 built, 0.0 MiB DL] building python3.9-PyQt5-5.15.4 (buildPhase):   g++ -c -pip
error: builder for '/nix/store/q8qasrjwqzdskg2lskwfdivw992n872v-python3.9-PyQt5-5.15.4.drv' failed with exit code 1;
       last 10 log lines:
       >   Stored in directory: /build/pip-ephem-wheel-cache-vz3u7miw/wheels/cd/3f/5d/9435146fd48488b53ec1d4536e6c05cb66253e156fca019124
       > Successfully built PyQt5
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > glibPreInstallPhase
       > glibPreInstallPhase
       > installing       > Executing pipInstallPhase
       > /build/PyQt5-5.15.4/dist /build/PyQt5-5.15.4
       > ERROR: PyQt5-5.15.4-cp36-abi3-manylinux1_aarch64.whl is not a supported wheel on this platform.
```
