From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] nanopb: add tests for running nanopb_generator.py directly
Date: Sat, 12 Dec 2026 23:25:27 +0000
Message-ID: <601547.c7661954026@nixpkgs.nixlore.dev>
In-Reply-To: <601547@nixpkgs.nixlore.dev>
References: <601547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601547#issuecomment-7661954026
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601547 --package nanopb.tests.simple-proto2 --package nanopb.tests.generator-py-without-protoc --package nanopb --package nanopb.tests.message-with-annotations --package nanopb.tests.message-with-options --package nanopb.tests.simple-proto3 --package nanopb.tests.generator-py-ignores-user-site`
Commit: `ab64e6e547a29eba1f8f816efed0977584f1665f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nanopb.tests.generator-py-ignores-user-site
- nanopb.tests.generator-py-without-protoc

  :white_check_mark: 5 packages built:

- nanopb
- nanopb.tests.message-with-annotations
- nanopb.tests.message-with-options
- nanopb.tests.simple-proto2
- nanopb.tests.simple-proto3

---

nanopb.tests.generator-py-ignores-user-site
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }

         **********************************************************************
         *** Could not import the Google protobuf Python libraries          ***
         ***                                                                ***
         *** Easiest solution is often to install the dependencies via pip: ***
         ***    pip install protobuf grpcio-tools                           ***
         **********************************************************************

Traceback (most recent call last):
  File &quot;/nix/store/v6fampyxwgsf4imm84r131kjihkmfyqr-nanopb-0.4.9.1/bin/nanopb_generator.py&quot;, line 22, in &lt;module&gt;
    from nanopb.generator.nanopb_generator import main_cli, main_plugin
  File &quot;/nix/store/1z2lki3i923pxs1nj2i6zqa64wcrlc66-python3.14-nanopb-0.4.9.1/lib/python3.14/site-packages/nanopb/generator/nanopb_generator.py&quot;, line 34, in &lt;module&gt;
    import google.protobuf.text_format as text_format
  File &quot;/build/userbase/lib/python3.14/site-packages/google/protobuf/__init__.py&quot;, line 1, in &lt;module&gt;
    raise ImportError(&quot;shadowed protobuf from the user site was imported&quot;)
ImportError: shadowed protobuf from the user site was imported</pre>

nanopb.tests.generator-py-without-protoc
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s21gjfp7qjvviggjps0nl1n3pcfyflqi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Traceback (most recent call last):
  File &quot;/nix/store/v6fampyxwgsf4imm84r131kjihkmfyqr-nanopb-0.4.9.1/bin/nanopb_generator.py&quot;, line 22, in &lt;module&gt;
    from nanopb.generator.nanopb_generator import main_cli, main_plugin
ModuleNotFoundError: No module named &#x27;nanopb&#x27;</pre>
