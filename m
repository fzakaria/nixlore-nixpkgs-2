From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrate qt515
Date: Tue, 05 Jan 2021 17:03:46 +0000
Message-ID: <106742.c754765961@nixpkgs.nixlore.dev>
In-Reply-To: <106742@nixpkgs.nixlore.dev>
References: <106742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106742#issuecomment-754765961
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No unfunctional executables besides:
```
(ins)[nix-shell:~/.cache/nixpkgs-review/pr-106742-1]$ ./results/seafile-shared/bin/seaf-cli --help
Traceback (most recent call last):
  File "/nix/store/bbp37c848krz0lnkarypkhrsnvjr5bkz-seafile-shared-8.0.1/bin/.seaf-cli-wrapped", line 99, in <module>
    import seafile
  File "/nix/store/bbp37c848krz0lnkarypkhrsnvjr5bkz-seafile-shared-8.0.1/lib/python3.8/site-packages/seafile/__init__.py", line 2, in <module>
    from .rpcclient import SeafileRpcClient as RpcClient
  File "/nix/store/bbp37c848krz0lnkarypkhrsnvjr5bkz-seafile-shared-8.0.1/lib/python3.8/site-packages/seafile/rpcclient.py", line 1, in <module>
    from pysearpc import searpc_func, SearpcError, NamedPipeClient
ModuleNotFoundError: No module named 'pysearpc'
```
Which is not a regression as a similar error happens on master:
```
Traceback (most recent call last):
  File "/nix/store/pihq9hv0knyw7rvlb6cvmf91iniyva0a-seafile-shared-7.0.10/bin/.seaf-cli-wrapped", line 93, in <module>
    import urllib.request, urllib.parse, urllib.error
ImportError: No module named request
```
