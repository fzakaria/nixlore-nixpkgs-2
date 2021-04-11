From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.karton-core: init at 4.2.0
Date: Sun, 11 Apr 2021 14:51:12 +0000
Message-ID: <119082.r633021652@nixpkgs.nixlore.dev>
In-Reply-To: <119082@nixpkgs.nixlore.dev>
References: <119082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119082#pullrequestreview-633021652
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119082#issuecomment-817318897)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-119082/results/python38Packages.karton-core/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from karton.core import Producer, Task
>>> if __name__ == "__main__":
...     foo_producer = Producer(identity="foobar-producer")
...     for i in range(5):
...         task = Task(headers={"type": "foobar"}, payload={"n": i})
...         foo_producer.send_task(task)
... 
Traceback (most recent call last):
[...]
  File "/nix/store/z7hcf0c5s91nynci7xn61l35jkgp75z8-python3.8-karton-core-4.2.0/lib/python3.8/site-packages/karton/core/config.py", line 43, in __init__
    raise RuntimeError("Missing MinIO configuration")
RuntimeError: Missing MinIO configuration
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
