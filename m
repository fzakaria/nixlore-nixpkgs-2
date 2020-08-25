From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Tue, 25 Aug 2020 23:51:24 +0000
Message-ID: <95870.c680324449@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-680324449
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some code examples:

`withPackages` makes it look like i did `pip install pandas`:
```
$ nix-build -E 'with import <nixpkgs> { }; python37.withPackages(ps: with ps; [ pandas ])'
....
$ ls ./result/lib/python3.7/site-packages/
__pycache__                     lxml-4.5.2.dist-info      python_dateutil-2.8.1.dist-info  sqlalchemy
beautifulsoup4-4.9.1.dist-info  mock                      pytz                             SQLAlchemy-1.3.18.dist-info
bottleneck                      mock-4.0.2.dist-info      pytz-2020.1.dist-info            tables
Bottleneck-1.3.2.dist-info      numexpr                   README.txt                       tables-3.6.1.dist-info
bs4                             numexpr-2.7.1.dist-info   scipy                            webencodings
dateutil                        numpy                     scipy-1.5.2.dist-info            webencodings-0.5.1.dist-info
et_xmlfile                      numpy-1.19.1.dist-info    setuptools_scm                   xlrd
et_xmlfile-1.0.1.dist-info      openpyxl                  setuptools_scm-4.1.2.dist-info   xlrd-1.2.0.dist-info
html5lib                        openpyxl-3.0.4.dist-info  sitecustomize.py                 xlwt
html5lib-1.0.1.dist-info        pandas                    six-1.15.0.dist-info             xlwt-1.3.0.dist-info
jdcal-1.4.1.dist-info           pandas-1.1.0.dist-info    six.py
jdcal.py                        pbr                       soupsieve
lxml                            pbr-5.4.5.dist-info       soupsieve-2.0.1.dist-info
```
whereas, just referencing the package only makes a reference to pandas, however, the propagated-build-inputs is used to construct the PYTHONPATH when needed
```
$ nix-build -A python3Packages.pandas
/nix/store/lclvg47xl3jpkffpqi550glmf2cpxcny-python3.8-pandas-1.1.0
$ tree -L 4 ./result
./result
├── lib
│   └── python3.8
│       └── site-packages
│           ├── pandas
│           └── pandas-1.1.0.dist-info
└── nix-support
    └── propagated-build-inputs
```
