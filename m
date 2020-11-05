From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pip: make reproducible
Date: Thu, 05 Nov 2020 13:33:57 +0000
Message-ID: <102222.c722380794@nixpkgs.nixlore.dev>
In-Reply-To: <102222@nixpkgs.nixlore.dev>
References: <102222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102222#issuecomment-722380794
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This triggered failures in case of `format = "pyproject";` and this will probably block staging-next.

It seems as if ~the build phase is run twice, in which case its not because of a bug in this patch, but because of a mistake in the hook `pip-build-hook.sh`.~ a temporary directory is created twice, but I don't yet know why.

Grep for `format = "pyproject";` to find projects. Easiest to test is probably `python3.pkgs.flit-core`.

```
Building wheels for collected packages: pipdate
ERROR: Exception:
Traceback (most recent call last):
  File "/nix/store/86jpajr49njgc228c5dqk0k4haimn95s-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/cli/base_command.py", line 188, in _main
    status = self.run(options, args)
  File "/nix/store/86jpajr49njgc228c5dqk0k4haimn95s-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/cli/req_command.py", line 185, in wrapper
    return func(self, options, args)
  File "/nix/store/86jpajr49njgc228c5dqk0k4haimn95s-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/commands/wheel.py", line 169, in run
    build_successes, build_failures = build(
  File "/nix/store/86jpajr49njgc228c5dqk0k4haimn95s-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/wheel_builder.py", line 285, in build
    wheel_file = _build_one(
  File "/nix/store/86jpajr49njgc228c5dqk0k4haimn95s-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/wheel_builder.py", line 190, in _build_one
    return _build_one_inside_env(
  File "/nix/store/86jpajr49njgc228c5dqk0k4haimn95s-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/wheel_builder.py", line 202, in _build_one_inside_env
    with TempDirectory(kind="wheel") as temp_dir:
  File "/nix/store/86jpajr49njgc228c5dqk0k4haimn95s-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/utils/temp_dir.py", line 138, in __init__
    path = self._create(kind)
  File "/nix/store/86jpajr49njgc228c5dqk0k4haimn95s-python3.8-pip-20.1.1/lib/python3.8/site-packages/pip/_internal/utils/temp_dir.py", line 187, in _create
    os.mkdir(path)
FileExistsError: [Errno 17] File exists: '/build/pip-wheel-immobile'
```
