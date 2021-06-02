From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitRepo: Add import to ssl module to avoid runtime error
Date: Wed, 02 Jun 2021 23:11:58 +0000
Message-ID: <125373.c853441105@nixpkgs.nixlore.dev>
In-Reply-To: <125373@nixpkgs.nixlore.dev>
References: <125373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125373#issuecomment-853441105
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now running into this issue:
```
Downloading Repo source from https://gerrit.googlesource.com/git-repo
repo: Updating release signing keys to keyset ver 2.3
Downloading manifest from https://github.com/GPUOpen-Drivers/AMDVLK.git
remote: Enumerating objects: 17, done.
remote: Counting objects: 100% (17/17), done.
remote: Compressing objects: 100% (17/17), done.
remote: Total 17 (delta 3), reused 9 (delta 0), pack-reused 0

repo has been initialized in /nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src
Traceback (most recent call last):
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/main.py", line 627, in <module>
    _Main(sys.argv[1:])
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/main.py", line 603, in _Main
    result = run()
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/main.py", line 596, in <lambda>
    run = lambda: repo._Run(name, gopts, argv) or 0
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/main.py", line 262, in _Run
    result = cmd.Execute(copts, cargs)
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/subcmds/sync.py", line 1008, in Execute
    ssh_proxy.sock()
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/ssh.py", line 270, in sock
    if version() < (6, 7):
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/ssh.py", line 54, in version
    return _parse_ssh_version()
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/ssh.py", line 42, in _parse_ssh_version
    ver_str = _run_ssh_version()
  File "/nix/store/q6l15n954w49z8dpvc48cia9fim6n3xm-amdvlk-src/.repo/repo/ssh.py", line 36, in _run_ssh_version
    return subprocess.check_output(['ssh', '-V'], stderr=subprocess.STDOUT).decode()
  File "/nix/store/n8fzm8kyvxkczma71sir15v9n2jas39w-python3-3.8.9/lib/python3.8/subprocess.py", line 415, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
  File "/nix/store/n8fzm8kyvxkczma71sir15v9n2jas39w-python3-3.8.9/lib/python3.8/subprocess.py", line 493, in run
    with Popen(*popenargs, **kwargs) as process:
  File "/nix/store/n8fzm8kyvxkczma71sir15v9n2jas39w-python3-3.8.9/lib/python3.8/subprocess.py", line 858, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/n8fzm8kyvxkczma71sir15v9n2jas39w-python3-3.8.9/lib/python3.8/subprocess.py", line 1704, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'ssh'
builder for '/nix/store/0zp7r9v8y173rh40s6zgvzlqi6d5nvg7-amdvlk-src.drv' failed with exit code 1
```
Any ideas?
