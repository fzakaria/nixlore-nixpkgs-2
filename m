From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs manual build failure
Date: Thu, 02 Feb 2023 18:44:08 +0000
Message-ID: <214209.c1414200299@nixpkgs.nixlore.dev>
In-Reply-To: <214209@nixpkgs.nixlore.dev>
References: <214209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214209#issuecomment-1414200299
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is some NixOS module on your system has `#` at the beginning of a line of an option description. Do you use any extra NixOS modules?

I tried reproducing it as follows:
```patch
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -37,6 +37,8 @@ in
           default = "nginx";
           description = lib.mdDoc ''
             User account under which both the service and the web-application run.
+
+            # foo
           '';
         };
 
```
But that showed the option name, not sure why it does not do that in your case:
```ShellSession
$ nix-build nixos/release.nix -A manualHTML.x86_64-linux
these 4 derivations will be built:
  /nix/store/v8l8brjnblacrshjm4b5ljvjn6riqlpl-options-docbook.xml.drv
  /nix/store/x6j6vg1lwhwshjj4bdm8ifnzs0slb2y3-generated-docbook.drv
  /nix/store/galirrzifqp6bj471jhr1bqk7nccjgld-nixos-manual-combined.drv
  /nix/store/jaj0dbz1gnimyfz9kkhnsxqddw4gqzc4-nixos-manual-html.drv
building '/nix/store/v8l8brjnblacrshjm4b5ljvjn6riqlpl-options-docbook.xml.drv'...
Traceback (most recent call last):
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 144, in add_options
    self._options[name] = RenderedOption(option['loc'], self._convert_one(option))
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 123, in _convert_one
    result += self._render_description(desc)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 182, in _render_description
    return super()._render_description(desc)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 112, in _render_description
    return [ self._render(desc['text']) ]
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
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 154, in heading_open
    raise RuntimeError("md token not supported in options doc", token)
RuntimeError: ('md token not supported in options doc', Token(type='heading_open', tag='h1', nesting=1, attrs={}, map=[2, 3], level=0, children=None, content='', markup='#', info='', meta={}, block=True, hidden=False))

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/bin/.nixos-render-docs-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/__init__.py", line 20, in main
    options.run_cli(args)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 282, in run_cli
    _run_cli_db(args)
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 272, in _run_cli_db
    md.add_options(json.load(f))
  File "/nix/store/jmhw25z7dxrpj78h3l98bnhd3jr1wgkc-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 146, in add_options
    raise Exception(f"Failed to render option {name}") from e
Exception: Failed to render option services.selfoss.user
```
