From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Fri, 21 Apr 2023 23:27:43 +0000
Message-ID: <164515.c1518420531@nixpkgs.nixlore.dev>
In-Reply-To: <164515@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#issuecomment-1518420531
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to patch some FHS paths to make this package work in all contexts. Currently, it first looks for the deprecated [`ifconfig` binary in `/sbin`, `/usr/sbin`, `/bin` and `/usr/bin`](https://github.com/ftao/python-ifcfg/blob/7f2cc2e197ca4f768d5744dc631d148f95409c3e/src/ifcfg/parser.py#L234). On NixOS or in the build sandbox this will always fail, so it will fallback to just plain `ifconfig`. It then [checks whether `ifconfig` exists as a file](https://github.com/ftao/python-ifcfg/blob/7f2cc2e197ca4f768d5744dc631d148f95409c3e/src/ifcfg/__init__.py#L25) (as it is expecting an absolute path and it looks like the author didn't consider the fallback), which will also always fail (even if `ifconfig` as in `PATH`).

It will then switch to trying the `ip` command (which is what we want). It will [search for the `ip` binary in the same set of paths](https://github.com/ftao/python-ifcfg/blob/7f2cc2e197ca4f768d5744dc631d148f95409c3e/src/ifcfg/parser.py#L312), and again fallback to plain `ip` when it is not found. Finally, it will [check whether `ip` exists as a file](https://github.com/ftao/python-ifcfg/blob/7f2cc2e197ca4f768d5744dc631d148f95409c3e/src/ifcfg/__init__.py#L27), which will again fail. In this case, it prints a warning but continues anyway. If `ip` is available in `PATH` it will be successfully executed despite the warning. This is what happens while running the tests, where we get the warning but the tests succeed anyway.

Additionally, it uses the hardcoded command `/sbin/ip route` to determine the default interface, which will never work on NixOS.

The following should fix all these issues:
```nix
postPatch = ''
  substituteInPlace src/ifcfg/parser.py \
    --replace "['/sbin', '/usr/sbin', '/bin', '/usr/bin']" "['${iproute2}/bin']" \
    --replace /sbin/ip '${iproute2}/bin/ip'
'';
```
This will also allow you to remove `iproute2` from `propagatedBuildInputs` and `checkInputs`.

The first replacement will replace the search paths for both `ifconfig` and `ip`, which will prevent the library from impurely using `ifconfig`, even on non-NixOS systems where `ifconfig` in available in a FHS path, and will allow it to always find `ip`. The second replacement allows the default interface functionality to work.
