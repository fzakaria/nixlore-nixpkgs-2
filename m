From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.build: 0.3.0 -> 0.5.1
Date: Sat, 03 Jul 2021 15:00:41 +0000
Message-ID: <129044.c873419928@nixpkgs.nixlore.dev>
In-Reply-To: <129044@nixpkgs.nixlore.dev>
References: <129044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129044#issuecomment-873419928
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concur - `devpi-server` is preventing us testing `devpi-client`.

On macos 10.15:

```
builder for '/nix/store/p5s459kmh613qkc1ncs71v7pj90i0map-python3.8-build-0.5.1.drv' failed with exit code 1; last 10 log lines:
          executable, script_dir, purelib = _find_executable_and_scripts(path)
      
          # Get the version of pip in the environment
  >       pip_distribution = next(iter(metadata.distributions(name='pip', path=[purelib])))
  E       StopIteration
  
  /nix/store/8adwxjj0ka1ynd7ly6bg6myj0cjqhgvv-python3.8-build-0.5.1/lib/python3.8/site-packages/build/env.py:221: StopIteration
  =========================== short test summary info ============================
  FAILED tests/test_env.py::test_can_get_venv_paths_with_conflicting_default_scheme
  ================= 1 failed, 70 passed, 51 deselected in 25.62s =================
```
