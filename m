From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.11] qtile: add more options to NixOS module and expose unwrapped package
Date: Fri, 31 Mar 2023 22:27:31 +0000
Message-ID: <223464.c1492678760@nixpkgs.nixlore.dev>
In-Reply-To: <223464@nixpkgs.nixlore.dev>
References: <223464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223464#issuecomment-1492678760
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the manual in the release-22.11 branch:
```
at@dev:/home/at/code/system/nixpkgs/nixos/doc/manual# make
nix-build ../../release.nix \
        --attr manualGeneratedSources.x86_64-linux \
        --out-link ./generated
[...]
building '/nix/store/52d62nbfs1haf5c1p4cjxwps73fd2x8a-options.json.drv'...
Traceback (most recent call last):
  File "/nix/store/vqb0s6db0cqm8k5z70nz97sap21zdf8i-mergeJSON.py", line 206, in convertMD
    option['description'] = convertString(name, option['description']['text'])
  File "/nix/store/vqb0s6db0cqm8k5z70nz97sap21zdf8i-mergeJSON.py", line 190, in convertString
    rendered = md(text)
  File "/nix/store/9gqz4917549knl2r140mqfgjbghim04r-python3-minimal-3.10.9-env/lib/python3.10/site-packages/mistune/markdown.py", line 65, in __call__
    return self.parse(s)
  File "/nix/store/9gqz4917549knl2r140mqfgjbghim04r-python3-minimal-3.10.9-env/lib/python3.10/site-packages/mistune/markdown.py", line 50, in parse
    result = self.block.render(tokens, self.inline, state)
  File "/nix/store/9gqz4917549knl2r140mqfgjbghim04r-python3-minimal-3.10.9-env/lib/python3.10/site-packages/mistune/block_parser.py", line 274, in render
    return inline.renderer.finalize(data)
  File "/nix/store/vqb0s6db0cqm8k5z70nz97sap21zdf8i-mergeJSON.py", line 127, in finalize
    return "".join(data)
  File "/nix/store/9gqz4917549knl2r140mqfgjbghim04r-python3-minimal-3.10.9-env/lib/python3.10/site-packages/mistune/block_parser.py", line 293, in _iter_render
    yield method(children)
  File "/nix/store/vqb0s6db0cqm8k5z70nz97sap21zdf8i-mergeJSON.py", line 60, in not_supported
    raise NotImplementedError("md node not supported yet", name, args, **kwargs)
NotImplementedError: ('md node not supported yet', 'block_html', ('<option>x11</option> or <option>wayland</option>.',))

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/vqb0s6db0cqm8k5z70nz97sap21zdf8i-mergeJSON.py", line 333, in <module>
    json.dump(convertMD(unpivot(options)), fp=sys.stdout)
  File "/nix/store/vqb0s6db0cqm8k5z70nz97sap21zdf8i-mergeJSON.py", line 217, in convertMD
    raise Exception(f"Failed to render option {name}: {str(e)}")
Exception: Failed to render option services.xserver.windowManager.qtile.backend: ('md node not supported yet', 'block_html', ('<option>x11</option> or <option>wayland</option>.',))
error: builder for '/nix/store/52d62nbfs1haf5c1p4cjxwps73fd2x8a-options.json.drv' failed with exit code 1;
       last 10 log lines:
       > NotImplementedError: ('md node not supported yet', 'block_html', ('<option>x11</option> or <option>wayland</option>.',))
       >
       > During handling of the above exception, another exception occurred:
       >
       > Traceback (most recent call last):
       >   File "/nix/store/vqb0s6db0cqm8k5z70nz97sap21zdf8i-mergeJSON.py", line 333, in <module>
       >     json.dump(convertMD(unpivot(options)), fp=sys.stdout)
       >   File "/nix/store/vqb0s6db0cqm8k5z70nz97sap21zdf8i-mergeJSON.py", line 217, in convertMD
       >     raise Exception(f"Failed to render option {name}: {str(e)}")
       > Exception: Failed to render option services.xserver.windowManager.qtile.backend: ('md node not supported yet', 'block_html', ('<option>x11</option> or <option>wayland</option>.',))
       For full logs, run 'nix log /nix/store/52d62nbfs1haf5c1p4cjxwps73fd2x8a-options.json.drv'.
error: 1 dependencies of derivation '/nix/store/vk899pgq8gxll7mp65wn34vm8hdk2237-options.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lnp3z71jpnljr0d2z1lz7b51x9saifa9-options-docbook.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ff7f40n6lk8y9gbxx6x7fjj4203srm8d-generated-docbook.drv' failed to build
make: *** [Makefile:28: generated] Error 1
```
