From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.setuptools: bootstrapping changed
Date: Mon, 22 Mar 2021 01:30:43 +0000
Message-ID: <117014.c803704984@nixpkgs.nixlore.dev>
In-Reply-To: <117014@nixpkgs.nixlore.dev>
References: <117014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117014#issuecomment-803704984
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had issues with getting `boostrapped-pip` to build when trying to just vendor the bootstrap script. 

```
++ /nix/store/555digis0k4642hmvd0pwzvc2aw5gn09-python3-3.8.8/bin/python3.8 -m pip install --no-build-isolation --no-index --prefix=/nix/store/q86whd0vvfyblyq53az37233vaklqw7f-python3.8-bootstrapped-pip-21.0.1 --ignore-installed --no-dependencies --no-cache .
Processing /build/setuptools
    Preparing wheel metadata ... error
    ERROR: Command errored out with exit status 1:
     command: /nix/store/555digis0k4642hmvd0pwzvc2aw5gn09-python3-3.8.8/bin/python3.8 /build/pip/src/pip/_vendor/pep517/_in_process.py prepare_metadata_for_build_wheel /build/tmps7c2loln
         cwd: /build/pip-req-build-yku5fwwx
    Complete output (24 lines):
    running dist_info
    creating /build/pip-modern-metadata-js1r307r/setuptools.egg-info
    writing /build/pip-modern-metadata-js1r307r/setuptools.egg-info/PKG-INFO
    writing dependency_links to /build/pip-modern-metadata-js1r307r/setuptools.egg-info/dependency_links.txt
    writing entry points to /build/pip-modern-metadata-js1r307r/setuptools.egg-info/entry_points.txt
    writing requirements to /build/pip-modern-metadata-js1r307r/setuptools.egg-info/requires.txt
    writing top-level names to /build/pip-modern-metadata-js1r307r/setuptools.egg-info/top_level.txt
    writing manifest file '/build/pip-modern-metadata-js1r307r/setuptools.egg-info/SOURCES.txt'
    package init file 'setuptools/tests/indexes/__init__.py' not found (or not a regular file)
    package init file 'setuptools/tests/indexes/test_links_priority/__init__.py' not found (or not a regular file)
    package init file 'setuptools/tests/indexes/test_links_priority/simple/__init__.py' not found (or not a regular file)
    package init file 'setuptools/tests/indexes/test_links_priority/simple/foobar/__init__.py' not found (or not a regular file)
    package init file 'pkg_resources/tests/data/__init__.py' not found (or not a regular file)
    package init file 'pkg_resources/tests/data/my-test-package-source/__init__.py' not found (or not a regular file)
    package init file 'pkg_resources/tests/data/my-test-package_zipped-egg/__init__.py' not found (or not a regular file)
    package init file 'pkg_resources/tests/data/my-test-package_unpacked-egg/__init__.py' not found (or not a regular file)
    package init file 'pkg_resources/tests/data/my-test-package-zip/__init__.py' not found (or not a regular file)
    reading manifest file '/build/pip-modern-metadata-js1r307r/setuptools.egg-info/SOURCES.txt'
    reading manifest template 'MANIFEST.in'
    warning: no files found matching '*.py' under directory 'tests'
    warning: no files found matching 'Makefile' under directory 'docs'
    writing manifest file '/build/pip-modern-metadata-js1r307r/setuptools.egg-info/SOURCES.txt'
    creating '/build/pip-modern-metadata-js1r307r/setuptools.dist-info'
    error: invalid command 'bdist_wheel'
```

I'm assuming this is because we put pip, wheel, and setuptools in separate directories, and then the wheel commands will never be imported, as setuptools will be traversed first. But I'm not sure how it was working previously.

I guess I could have tried just moved the 3 sources into a single directory, and see if that could have worked, but I already deleted all the work because I was getting frustrated :)
