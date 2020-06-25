From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8: fix dependencies
Date: Thu, 25 Jun 2020 10:01:40 +0000
Message-ID: <90366.c649441619@nixpkgs.nixlore.dev>
In-Reply-To: <90366@nixpkgs.nixlore.dev>
References: <90366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90366#issuecomment-649441619
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @Mic92 master is broken for me now because of this dependency
```
❯ flake8 --version
Traceback (most recent call last):
  File "/nix/store/0r3m3fshl6r2mj9k2g3n7wc7kh1lqh08-python3.7-flake8-3.8.3/bin/.flake8-wrapped", line 6, in <module>
    from flake8.main.cli import main
  File "/nix/store/0r3m3fshl6r2mj9k2g3n7wc7kh1lqh08-python3.7-flake8-3.8.3/lib/python3.7/site-packages/flake8/main/cli.py", line 5, in <module>
    from flake8.main import application
  File "/nix/store/0r3m3fshl6r2mj9k2g3n7wc7kh1lqh08-python3.7-flake8-3.8.3/lib/python3.7/site-packages/flake8/main/application.py", line 11, in <module>
    from flake8 import checker
  File "/nix/store/0r3m3fshl6r2mj9k2g3n7wc7kh1lqh08-python3.7-flake8-3.8.3/lib/python3.7/site-packages/flake8/checker.py", line 18, in <module>
    from flake8 import processor
  File "/nix/store/0r3m3fshl6r2mj9k2g3n7wc7kh1lqh08-python3.7-flake8-3.8.3/lib/python3.7/site-packages/flake8/processor.py", line 13, in <module>
    from flake8 import utils
  File "/nix/store/0r3m3fshl6r2mj9k2g3n7wc7kh1lqh08-python3.7-flake8-3.8.3/lib/python3.7/site-packages/flake8/utils.py", line 16, in <module>
    from flake8._compat import lru_cache
  File "/nix/store/0r3m3fshl6r2mj9k2g3n7wc7kh1lqh08-python3.7-flake8-3.8.3/lib/python3.7/site-packages/flake8/_compat.py", line 12, in <module>
    import importlib_metadata
ModuleNotFoundError: No module named 'importlib_metadata'

```
