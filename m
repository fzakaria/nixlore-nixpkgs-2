From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gssapi: fix tests, 1.6.2 -> 1.6.9
Date: Sun, 20 Sep 2020 16:38:36 +0000
Message-ID: <97873.c695807735@nixpkgs.nixlore.dev>
In-Reply-To: <97873@nixpkgs.nixlore.dev>
References: <97873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97873#issuecomment-695807735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should also remove shouldbe from the dependencies, or else that failure will propagate to gssapi:
```
builder for '/nix/store/pv86mnsxhjr3mz3kanlffl3dwdyg3z0m-python3.8-shouldbe-0.1.2.drv' failed with exit code 1; last 10 log lines:
      from should_be import core
    File "/build/shouldbe-0.1.2/should_be/core.py", line 264, in <module>
      class ObjectMixin(BaseMixin):
    File "/build/shouldbe-0.1.2/should_be/core.py", line 334, in ObjectMixin
      alias_method('should_be_true', should_be_truthy)
    File "/build/shouldbe-0.1.2/should_be/core.py", line 169, in alias_method
      new_code = buildCode(oc, name=new_name)
    File "/build/shouldbe-0.1.2/should_be/core.py", line 136, in buildCode
      resc = CodeType(argcount or baseCode.co_argcount,
  TypeError: an integer is required (got type bytes)
cannot build derivation '/nix/store/aj7nhajw0pzq6lmm7jqrskqs7awy23vq-python3.8-gssapi-1.6.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jgas3kylvs2pghwqqwbv8q6q1jd86wrx-python3.8-asyncssh-2.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2r0ckwfa46zi8q0ig30mp22yf9hwg136-env.drv': 2 dependencies couldn't be built
[3 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/2r0ckwfa46zi8q0ig30mp22yf9hwg136-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/97873
2 packages failed to build:
python38Packages.asyncssh python38Packages.gssapi

2 packages built:
python37Packages.asyncssh python37Packages.gssapi
```
