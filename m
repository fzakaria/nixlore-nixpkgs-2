From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.deprecated: build offline documentation
Date: Sun, 07 May 2023 17:37:59 +0000
Message-ID: <208963.c1537501218@nixpkgs.nixlore.dev>
In-Reply-To: <208963@nixpkgs.nixlore.dev>
References: <208963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208963#issuecomment-1537501218
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


 <q>nix-build -A python3.pkgs.deprecated.doc</q>
Documentation is definitely non-empty:
```
>> nix-build -A python3.pkgs.deprecated.doc
/nix/store/jjv2ip4vgvpk2rq4xpk0x1w2xqqwjbgs-python3.10-deprecated-1.2.13-doc
nixpkgs on &patch/v1/python3.pkgs.deprecated on ☁  dbogatov@interfacefinancial.com(us-east4)
>> tree /nix/store/jjv2ip4vgvpk2rq4xpk0x1w2xqqwjbgs-python3.10-deprecated-1.2.13-doc
/nix/store/jjv2ip4vgvpk2rq4xpk0x1w2xqqwjbgs-python3.10-deprecated-1.2.13-doc
└── share
    └── doc
        └── python3.10-deprecated-1.2.13
            └── html
                ├── _images
                │   └── banner.png
                ├── _static
                │   ├── _sphinx_javascript_frameworks_compat.js
                │   ├── alabaster.css
                │   ├── banner.png
                │   ├── basic.css
                │   ├── custom.css
                │   ├── doctools.js
                │   ├── documentation_options.js
                │   ├── file.png
                │   ├── jquery-3.6.0.js
                │   ├── jquery.js
                │   ├── language_data.js
                │   ├── logo-full.png
                │   ├── minus.png
                │   ├── plus.png
                │   ├── pygments.css
                │   ├── searchtools.js
                │   ├── sphinx_highlight.js
                │   ├── title-page.jpg
                │   ├── underscore-1.13.1.js
                │   └── underscore.js
                ├── api.html
                ├── changelog.html
                ├── contributing.html
                ├── genindex.html
                ├── index.html
                ├── installation.html
                ├── introduction.html
                ├── license.html
                ├── objects.inv
                ├── py-modindex.html
                ├── search.html
                ├── searchindex.js
                ├── sphinx_deco.html
                ├── tutorial.html
                └── white_paper.html

6 directories, 36 files
```
<q>nix-build -A python3.pkgs.deprecated</q>
Output definitely contains python code:
```
>> nix-build -A python3.pkgs.deprecated
/nix/store/vipw2sl6pxin7ndcdpki9q1v093lkb0w-python3.10-deprecated-1.2.13
nixpkgs on &patch/v1/python3.pkgs.deprecated on ☁  dbogatov@interfacefinancial.com(us-east4)
>> tree /nix/store/vipw2sl6pxin7ndcdpki9q1v093lkb0w-python3.10-deprecated-1.2.13
/nix/store/vipw2sl6pxin7ndcdpki9q1v093lkb0w-python3.10-deprecated-1.2.13
├── lib
│   └── python3.10
│       └── site-packages
│           ├── Deprecated-1.2.13.dist-info
│           │   ├── INSTALLER
│           │   ├── LICENSE.rst
│           │   ├── METADATA
│           │   ├── RECORD
│           │   ├── REQUESTED
│           │   ├── WHEEL
│           │   ├── direct_url.json
│           │   └── top_level.txt
│           └── deprecated
│               ├── __init__.py
│               ├── __pycache__
│               │   ├── __init__.cpython-310.pyc
│               │   ├── classic.cpython-310.pyc
│               │   └── sphinx.cpython-310.pyc
│               ├── classic.py
│               └── sphinx.py
└── nix-support
    └── propagated-build-inputs

7 directories, 15 files
```
Building `python3.pkgs.redis` and `python3.pkgs.pygithub`....

UPD: I should probably update my scripts to include above automatically.
UPD: Seems that `flit` is broken. Not sure because of `deprecated`.
