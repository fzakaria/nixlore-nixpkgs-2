From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Wed, 19 Apr 2023 06:50:56 +0000
Message-ID: <214720.c1514217361@nixpkgs.nixlore.dev>
In-Reply-To: <214720@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#issuecomment-1514217361
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214720` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.ruff-lsp
- python310Packages.ruff-lsp.dist
- python311Packages.ruff-lsp
- python311Packages.ruff-lsp.dist

Tests are failing:
```
error: builder for '/nix/store/2y40r03xspznxfqr8pd968i6i3mvn1zf-python3.11-ruff-lsp-0.0.24.drv' failed with exit code 1;
+                   'range': {'end': {'character': 10, 'line': 0},
+                             'start': {'character': 7, 'line': 0}},
+                   'severity': 2,
+                   'source': 'Ruff',
+                   'tags': [1]},
+                  {'code': 'F821',
+                   'data': {'fix': None, 'noqa_row': 3},
+                   'message': 'Undefined name `x`',
+                   'range': {'end': {'character': 7, 'line': 2},
+                             'start': {'character': 6, 'line': 2}},
+                   'severity': 1,
+                   'source': 'Ruff'}],
- {'diagnostics': [], 'uri': 'file:///build/tmp7mmxyo8r.py'}
? -------------------

+  'uri': 'file:///build/tmp7mmxyo8r.py'}

======================================================================
FAIL: test_no_initialization_options (tests.test_server.TestServer.test_no_initialization_options)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/ruff_lsp-0.0.24/tests/test_server.py", line 181, in test_no_initialization_options
    self.assertEqual(actual, expected)
AssertionError: {'uri[46 chars]s': []} != {'uri[46 chars]s': [{'range': {'start': {'line': 0, 'characte[533 chars]f'}]}
+ {'diagnostics': [{'code': 'F401',
+                   'data': {'fix': {'edits': [{'content': '',
+                                               'end_location': {'column': 0,
+                                                                'row': 2},
+                                               'location': {'column': 0,
+                                                            'row': 1}}],
+                                    'message': 'Remove unused import: `sys`'},
+                            'noqa_row': 1},
+                   'message': '`sys` imported but unused',
+                   'range': {'end': {'character': 10, 'line': 0},
+                             'start': {'character': 7, 'line': 0}},
+                   'severity': 2,
+                   'source': 'Ruff',
+                   'tags': [1]},
+                  {'code': 'F821',
+                   'data': {'fix': None, 'noqa_row': 3},
+                   'message': 'Undefined name `x`',
+                   'range': {'end': {'character': 7, 'line': 2},
+                             'start': {'character': 6, 'line': 2}},
+                   'severity': 1,
+                   'source': 'Ruff'}],
- {'diagnostics': [], 'uri': 'file:///build/tmppxpuymvg.py'}
? -------------------

+  'uri': 'file:///build/tmppxpuymvg.py'}

----------------------------------------------------------------------
Ran 2 tests in 0.722s

FAILED (failures=2)
```
