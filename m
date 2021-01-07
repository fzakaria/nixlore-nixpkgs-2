From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Thu, 07 Jan 2021 19:12:55 +0000
Message-ID: <108041.c756321418@nixpkgs.nixlore.dev>
In-Reply-To: <108041@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#issuecomment-756321418
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the logs of the darwin build:

* flent:
> ```
> /nix/store/j74xji76j8r2y3ysikxjn80q3azv68wa-xvfb-run/bin/.xvfb-run-wrapped: line 159: mcookie: command not found
> ```
Seems to be unrelated.

* gnuradio-unwrapped: Log link is broken

* plover.dev:
> ```
> subprocess.CalledProcessError: Command '('/nix/store/kfc3pkyk1y490y130rvh8af0vvjvw1cw-python3-3.6.12/bin/python3.6', '-m', 'PyQt5.pyrcc_main', 'plover/gui_qt/resources/resources.qrc', '-o', 'plover/gui_qt/resources_rc.py')' died with <Signals.SIGSEGV: 11>.
> ```
Might be related. Does it build on master?

* poppler-qt5:
> ```
> [1mtypes.sip:30:56: [0m[0;1;31merror: [0m[1mordered comparison between pointer and zero ('PyObject *' (aka '_object *') and 'int')[0m
>         if (obj == NULL || PyList_SET_ITEM (l, i, obj) < 0)
> ```
According to [this](https://docs.python.org/3.7/c-api/list.html#c.PyList_SET_ITEM), `PyList_SET_ITEM` returns void, not `int` or `PyObject*`.

* qscintilla-qt5:
> ```
> Error: /nix/store/xd77janlp56f0izrgh6hqpjjwwlmvgq8-qtbase-5.12.9-dev/bin/qmake
> failed to create a Makefile from QScintilla.pro.
> ```
Not very helpful...
