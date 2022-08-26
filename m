From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 5.0.0 -> 5.0.1
Date: Fri, 26 Aug 2022 21:26:47 +0000
Message-ID: <188175.c1228962452@nixpkgs.nixlore.dev>
In-Reply-To: <188175@nixpkgs.nixlore.dev>
References: <188175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188175#issuecomment-1228962452
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims 10c1827eab020e6c4c3a88b2c9d8fb04b92a3174 `graphviz: 5.0.0 -> 5.0.1`  to break `python310Packages.graphviz`:
```
$ nix build --no-link -f. -L python310Packages.graphviz
...
python3.10-graphviz> ________________ test_render[dot-plain-dot-core-core.dot.plain] ________________
python3.10-graphviz> capsys = <_pytest.capture.CaptureFixture object at 0x7ffff5c2fb50>
python3.10-graphviz> tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_render_dot_plain_dot_core0')
python3.10-graphviz> engine = 'dot', format_ = 'plain', renderer = 'dot', formatter = 'core'
python3.10-graphviz> expected_suffix = 'core.dot.plain', filename = 'hello.gv'
python3.10-graphviz> data = b'digraph { hello -> world }'
python3.10-graphviz>     @pytest.mark.exe
python3.10-graphviz>     @pytest.mark.parametrize(
python3.10-graphviz>         'format_, renderer, formatter, expected_suffix',
python3.10-graphviz>         [('pdf', None, None, 'pdf'),
python3.10-graphviz>          ('plain', 'dot', 'core', 'core.dot.plain')])
python3.10-graphviz>     @pytest.mark.parametrize('engine', ['dot'])
python3.10-graphviz>     def test_render(capsys, tmp_path, engine, format_, renderer, formatter,
python3.10-graphviz>                     expected_suffix, filename='hello.gv',
python3.10-graphviz>                     data=b'digraph { hello -> world }'):
python3.10-graphviz>         lpath = tmp_path / filename
python3.10-graphviz>         assert lpath.write_bytes(data) == len(data) == lpath.stat().st_size
python3.10-graphviz>         rendered = lpath.with_suffix(f'{lpath.suffix}.{expected_suffix}')
python3.10-graphviz>         with pytest.deprecated_call():
python3.10-graphviz>             result = graphviz.render(engine, format_, str(lpath),
python3.10-graphviz>                                      renderer, formatter)
python3.10-graphviz>         assert result == str(rendered)
python3.10-graphviz> >       assert rendered.stat().st_size
python3.10-graphviz> tests/backend/test_rendering.py:62:
python3.10-graphviz> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-graphviz> self = PosixPath('/build/pytest-of-nixbld/pytest-0/test_render_dot_plain_dot_core0/hello.gv.core.dot.plain')
python3.10-graphviz>     def stat(self, *, follow_symlinks=True):
python3.10-graphviz>         """
python3.10-graphviz>         Return the result of the stat() system call on this path, like
python3.10-graphviz>         os.stat() does.
python3.10-graphviz>         """
python3.10-graphviz> >       return self._accessor.stat(self, follow_symlinks=follow_symlinks)
python3.10-graphviz> E       FileNotFoundError: [Errno 2] No such file or directory: '/build/pytest-of-nixbld/pytest-0/test_render_dot_plain_dot_core0/hello.gv.core.dot.plain'
python3.10-graphviz> /nix/store/sz0j8k8ljh7y8qgyfxgqb3ws11bcy4gs-python3-3.10.6/lib/python3.10/pathlib.py:1097: FileNotFoundError
```
