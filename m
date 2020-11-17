From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph build broken in unstable
Date: Tue, 17 Nov 2020 23:34:33 +0000
Message-ID: <104047.c729277789@nixpkgs.nixlore.dev>
In-Reply-To: <104047@nixpkgs.nixlore.dev>
References: <104047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104047#issuecomment-729277789
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I just tried I bisect with 
```
nix-build -E 'with import ./. { config = {}; overlays = []; };
 python3.withPackages(ps: [
    ps.sphinx
    ps.flask
    ps.cython
    ps.setuptools
    ps.virtualenv
    # Libraries needed by the python tools
    ps.Mako
    # TODO ceph-common
    ps.cherrypy
    ps.dateutil
    ps.jsonpatch
    ps.pecan
    ps.prettytable
    ps.pyjwt
    ps.webob
    ps.bcrypt
    # scipy > 1.3 breaks diskprediction_local, leading to mgr hang on startup
    # Bump (and get rid of scipy_1_3) once these issues are resolved:
    # https://tracker.ceph.com/issues/42764 https://tracker.ceph.com/issues/45147
    ps.scipy_1_3
    ps.six
    ps.pyyaml
  ])'
```

and it also led me to 61a04f735af6a3cdbbb6d2d234fd2dfea934fd18.
