From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: 0.2.20230124-180750-hf8cd450a -> 0.2.20230228-144002-h9440b05e
Date: Sat, 18 Mar 2023 07:11:25 +0000
Message-ID: <219667.c1474755484@nixpkgs.nixlore.dev>
In-Reply-To: <219667@nixpkgs.nixlore.dev>
References: <219667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219667#issuecomment-1474755484
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

451c63214766d3bb8d078620cff4dc74463c5bc8 is the offending commit:
```
commit 451c63214766d3bb8d078620cff4dc74463c5bc8
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Wed Feb 8 21:42:08 2023 +0000

    python310Packages.setuptools: 65.0.3 -> 67.4.0

    https://setuptools.pypa.io/en/stable/history.html#v67-4-0

    Update license to MIT, add changelog URL, drop unnused rec.

    Refresh the setuptools-distutils-C++.patch.

 .../python-modules/setuptools/default.nix          | 11 +++++----
 .../setuptools/setuptools-distutils-C++.patch      | 28 +++++++++++-----------
 2 files changed, 20 insertions(+), 19 deletions(-)
```
This makes sense, because of these messages:
```
/nix/store/j9wa8hdvjin2kb0pmywhfni4kksw2v9v-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_normalization.py:93: SetuptoolsDeprecationWarning: Invalid version: '0.2.20230124-180750-hf8cd450a'.
        !!


        ###################
        # Invalid version #
        ###################
        '0.2.20230124-180750-hf8cd450a' is not valid according to PEP 440.

        Please make sure specify a valid version for your package.
        Also note that future releases of setuptools may halt the build process
        if an invalid version is given.


!!

  warnings.warn(cleandoc(msg), SetuptoolsDeprecationWarning)

[snip]

setuptools.extern.packaging.version.InvalidVersion: Invalid version: '0.2.20230124-180750-hf8cd450a'
```
