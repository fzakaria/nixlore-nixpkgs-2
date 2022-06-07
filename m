From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Tue, 07 Jun 2022 18:03:50 +0000
Message-ID: <175510.c1149001230@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1149001230
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to make the build faster:

```py
# PyQt-builder-1.12.2/pyqtbuild/builder.py
    def get_options(self):

        default_jobs = os.environ.get("NIX_BUILD_CORES", 1)
        options.append(
                Option('jobs', option_type=int,
                        default=default_jobs,
                        help="run N make jobs in parallel", metavar='N'))
```

the first phase of the build (configure and codegen) is still slow (single core)

setting qt paths via qt.conf (https://github.com/NixOS/nixpkgs/pull/174306#issuecomment-1148842345) looks nice
but qmake cannot find qtdeclarative, and checkPhase throws

```
ModuleNotFoundError: No module named 'PyQt6.QtQml'
```

qmake vs nix multi prefix ...
