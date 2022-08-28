From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurobi: 9.5.1 -> 10.0.0
Date: Sun, 28 Aug 2022 11:52:16 +0000
Message-ID: <184217.c1229440920@nixpkgs.nixlore.dev>
In-Reply-To: <184217@nixpkgs.nixlore.dev>
References: <184217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184217#issuecomment-1229440920
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one script or binary is failing for me
```
[nix-shell:~/.cache/nixpkgs-review/pr-184217-2]$ ./results/gurobi/bin/gurobi.sh 

Traceback (most recent call last):
  File "/home/onny/.cache/nixpkgs-review/pr-184217-2/./results/gurobi/bin/gurobi.sh", line 7, in <module>
    from gurobipy import *
  File "/nix/store/cfpf9042gvr7rq3h5s0xs2lqnz72yccd-python3.9-gurobipy-9.1.2/lib/python3.9/site-packages/gurobipy/__init__.py", line 1, in <module>
    from .gurobipy import *
ImportError: /nix/store/cfpf9042gvr7rq3h5s0xs2lqnz72yccd-python3.9-gurobipy-9.1.2/lib/python3.9/site-packages/gurobipy/gurobipy.so: undefined symbol: _PyGen_Send

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/home/onny/.cache/nixpkgs-review/pr-184217-2/./results/gurobi/bin/gurobi.sh", line 13, in <module>
    print('%s' % e.message)
AttributeError: 'ImportError' object has no attribute 'message'
```
looks like an error
