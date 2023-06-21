From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Wed, 21 Jun 2023 14:17:08 +0000
Message-ID: <238990.c1600923557@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1600923557
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built Python 3.10.11 on top of master by modifying `pkgs/development/interpreters/python/default.nix`, the issue was not present. So it's probably related to the 3.10.11 -> 3.10.12 bump. But how?

```bash
$ nix-build -A python310Packages.tkinter.src
/nix/store/alwyn0d98l6w2xnd5x0chm1jfa1wff37-python3-3.10.12
$ find result/ | grep failed
result/lib/python3.10/lib-dynload/_tkinter.cpython-310-x86_64-linux-gnu_failed.so
```
