From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storm: switch to python3
Date: Mon, 09 May 2022 07:23:02 +0000
Message-ID: <169669.c1120738305@nixpkgs.nixlore.dev>
In-Reply-To: <169669@nixpkgs.nixlore.dev>
References: <169669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169669#issuecomment-1120738305
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not look too well...
```
[nix-shell:~/.cache/nixpkgs-review/pr-169669]$ results/storm/bin/storm --version
Traceback (most recent call last):
  File "/home/davidak/.cache/nixpkgs-review/pr-169669/results/storm/bin/storm.py", line 1493, in <module>
    main()
  File "/home/davidak/.cache/nixpkgs-review/pr-169669/results/storm/bin/storm.py", line 1489, in main
    raw_args.func(raw_args)
AttributeError: 'Namespace' object has no attribute 'func'
```
```
[nix-shell:~/.cache/nixpkgs-review/pr-169669]$ results/storm/bin/storm version
Traceback (most recent call last):
  File "/home/davidak/.cache/nixpkgs-review/pr-169669/results/storm/bin/storm.py", line 1493, in <module>
    main()
  File "/home/davidak/.cache/nixpkgs-review/pr-169669/results/storm/bin/storm.py", line 1489, in main
    raw_args.func(raw_args)
  File "/home/davidak/.cache/nixpkgs-review/pr-169669/results/storm/bin/storm.py", line 1458, in version
    exec_storm_class(
  File "/home/davidak/.cache/nixpkgs-review/pr-169669/results/storm/bin/storm.py", line 236, in exec_storm_class
    storm_log_dir = confvalue("storm.log.dir", storm_config_opts=storm_config_opts,
  File "/home/davidak/.cache/nixpkgs-review/pr-169669/results/storm/bin/storm.py", line 90, in confvalue
    output = subprocess.Popen(command, stdout=subprocess.PIPE).communicate()[0]
  File "/nix/store/01kia41csjia67pry1rv828i9pvnnqfq-python3-3.9.12/lib/python3.9/subprocess.py", line 951, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/01kia41csjia67pry1rv828i9pvnnqfq-python3-3.9.12/lib/python3.9/subprocess.py", line 1821, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'java'
```
These issues should be fixed first before touching it again.
