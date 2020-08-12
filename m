From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpp: bugfix
Date: Wed, 12 Aug 2020 06:26:05 +0000
Message-ID: <95218.r465622164@nixpkgs.nixlore.dev>
In-Reply-To: <95218@nixpkgs.nixlore.dev>
References: <95218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95218#pullrequestreview-465622164
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of `nixpkgs-review pr 95218` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:
- fpp

- tmuxPlugins.fpp

Interestingly, the Python `subprocess` module seems to have an (impure) dependency on `/bin/sh`
```
$ wrapit `realpath results/fpp/bin/fpp`
Traceback (most recent call last):
  File "/nix/store/vin4yxddc44mgc377g344d2x2p7zaiwp-fpp-0.9.2/share/fpp/src/processInput.py", line 11, in <module>
    import parse
  File "/nix/store/vin4yxddc44mgc377g344d2x2p7zaiwp-fpp-0.9.2/share/fpp/src/parse.py", line 242, in <module>
    PREPEND_PATH = str(getRepoPath().strip()) + '/'
  File "/nix/store/vin4yxddc44mgc377g344d2x2p7zaiwp-fpp-0.9.2/share/fpp/src/parse.py", line 212, in getRepoPath
    proc = subprocess.Popen(["git rev-parse --show-toplevel"],
  File "/nix/store/fjgnz0xfl04hsblsi4ym5y5akfh6mlmy-python3-3.8.5/lib/python3.8/subprocess.py", line 854, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/fjgnz0xfl04hsblsi4ym5y5akfh6mlmy-python3-3.8.5/lib/python3.8/subprocess.py", line 1702, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/bin/sh'
```

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
