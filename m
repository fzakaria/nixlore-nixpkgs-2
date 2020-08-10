From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkcut: init at 2.1.1
Date: Mon, 10 Aug 2020 17:42:23 +0000
Message-ID: <92990.r464440417@nixpkgs.nixlore.dev>
In-Reply-To: <92990@nixpkgs.nixlore.dev>
References: <92990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92990#pullrequestreview-464440417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please address the failing builds:
```
[14 built (2 failed), 6 copied (464.3 MiB), 52.0 MiB DL]
error: build of '/nix/store/24jny6q4nkfdxjl5zwxv3vwf5lj6nw8i-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/92990
2 packages failed to build:
python27Packages.bytecode python27Packages.qreactor

9 packages built:
inkcut python37Packages.bytecode python37Packages.enaml python37Packages.enamlx python37Packages.qreactor python38Packages.bytecode python38Packages.enaml python38Packages.enamlx python38Packages.qreactor
```
appears to be from missing "aenum", you may need to do:
```
  propagateBuildInputs = [ ... ] ++ lib.optionals (pythonOlder "3.6") [ aenum];
```
example failure:
```
  ERROR: Could not find a version that satisfies the requirement aenum>=2.0; python_version < "3.6" (from bytecode==0.11.0) (from versions: none)
  ERROR: No matching distribution found for aenum>=2.0; python_version < "3.6" (from bytecode==0.11.0)
builder for '/nix/store/412b3qkcm3frbawrj99lvqx0hcd2ff7d-python2.7-qreactor-unstable-2018-09-29.drv' failed
```
since this also affect python3.5, I would like to have the optional dependencies included.
