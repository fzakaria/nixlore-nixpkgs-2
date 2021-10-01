From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GNOME_Tweaks_=E2=80=9CSuspend_when_lid_is_closed=E2=80=9D_b?= =?utf-8?q?roken?=
Date: Fri, 01 Oct 2021 02:20:59 +0000
Message-ID: <136066.c931843181@nixpkgs.nixlore.dev>
In-Reply-To: <136066@nixpkgs.nixlore.dev>
References: <136066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136066#issuecomment-931843181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because I have a file `/run/current-system/sw/lib/python3.9/site-packages/gi/overrides/Gedit.py` which causes the `gi` module to exist but not have anything in it.

Even if you have python modules linked to your system profile, Python still should not pick them up. Unless something is contaminating the `PYTHONPATH` environment variable.

> > The binary needs a python wrapper.
> 
> Doesn't it have one?

By default, only executables in package’s `bin/` directory are wrapped:

https://github.com/NixOS/nixpkgs/blob/b929b0084f6052babd6c177ffa52aefe54da315e/pkgs/development/interpreters/python/wrap.sh#L3-L4
