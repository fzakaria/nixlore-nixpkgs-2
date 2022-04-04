From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling Python `libgpiod` for Raspberry Pi fails
Date: Mon, 04 Apr 2022 07:36:31 +0000
Message-ID: <166049.c1087217005@nixpkgs.nixlore.dev>
In-Reply-To: <166049@nixpkgs.nixlore.dev>
References: <166049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166049#issuecomment-1087217005
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Annoyingly, just adding `python3` to nativeBuildInputs doesn't fix this.

Looks like the armv6 python is on path somehow..
```
configure:19281: checking for a Python interpreter with version >= 3.0
configure:19299: python -c import sys # split strings by '.' and convert to numeric. Append some zeros # because we need at least 4 digits for the hex conversion. # map returns an iterator in Python 3.0 and a list in 2.x minver = list(map(int, '3.0'.split('.'))) + [0, 0, 0] minverhex = 0 # xrange is not present in Python 3.0 and range returns an iterator for i in list(range(0, 4)): minverhex = (minverhex << 8) + minver[i] sys.exit(sys.hexversion < minverhex)
./configure: line 19300: /nix/store/ka3chzpwx7xqpqfj1586zlva124xybnr-python3-armv6l-unknown-linux-gnueabihf-3.9.10/bin/python: cannot execute binary file: Exec format error
```
