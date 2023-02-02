From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-render-docs manual build failure
Date: Thu, 02 Feb 2023 16:19:04 +0000
Message-ID: <214209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214209
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I have a little bit of trouble with this new PR:

https://github.com/NixOS/nixpkgs/pull/212684
```
building '/nix/store/d4d59993gbfp4jqqhpn4dic1kglgrs2l-modules.xml.drv'...
Traceback (most recent call last):
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/bin/.nixos-render-docs-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/__init__.py", line 22, in main
    manual.run_cli(args)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/manual.py", line 141, in run_cli
    _run_cli_db(args)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/manual.py", line 131, in _run_cli_db
    md.add_section(section.id, chapters)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/manual.py", line 33, in add_section
    self._sections[-1].chapters.append(self._render(content))
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/md.py", line 385, in _render
    return self._md.renderer.render(tokens, self._md.options, env) # type: ignore[no-any-return]
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/docbook.py", line 46, in render
    result = super().render(tokens, options, env)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/md.py", line 101, in render
    return "".join(map(lambda arg: do_one(*arg), enumerate(tokens)))
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/md.py", line 101, in <lambda>
    return "".join(map(lambda arg: do_one(*arg), enumerate(tokens)))
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/md.py", line 98, in do_one
    return self.rules[token.type](tokens[i], tokens, i, options, env)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/docbook.py", line 230, in heading_open
    (tag, attrs) = self._heading_tag(token, tokens, i, options, env)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/manual.py", line 48, in _heading_tag
    raise RuntimeError("only one title heading allowed", token)
RuntimeError: ('only one title heading allowed', Token(type='heading_open', tag='h1', nesting=1, attrs={}, map=[120, 121], level=0, children=None, content='', markup='#', info='', meta={}, block=True, hidden=False))
error: builder for '/nix/store/d4d59993gbfp4jqqhpn4dic1kglgrs2l-modules.xml.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/a8bqisd13c3myqq9k3j5xxwjgqa3jv26-generated-docbook.drv' failed to build

```
nixpkgs unstable is at:

e1e1b192c1a nixos-unstable origin/nixos-unstable Merge pull request #213481 from lunik1/iosevka-buildnpmpackage

Ping @pennae  @jtojnar

Any ideas? Ideas on debugging still welcome.

best,
evrim.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214209
