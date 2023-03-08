From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-render-docs: use packageOverrides to construct python packages
Date: Wed, 08 Mar 2023 03:31:04 +0000
Message-ID: <218673.r1329927110@nixpkgs.nixlore.dev>
In-Reply-To: <218673@nixpkgs.nixlore.dev>
References: <218673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218673#pullrequestreview-1329927110
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

unfortunately this breaks `myst-parser` tests:
```
=========================== short test summary info ============================
FAILED tests/test_renderers/test_myst_config.py::test_cmdline[28-linkify] - SystemExit: 1
FAILED tests/test_renderers/test_myst_config.py::test_cmdline[38-gfm-strikethrough] - SystemExit: 1
FAILED tests/test_renderers/test_myst_config.py::test_cmdline[56-gfm-disallowed-html] - SystemExit: 1
FAILED tests/test_renderers/test_myst_config.py::test_cmdline[83-gfm-autolink] - SystemExit: 1
FAILED tests/test_sphinx/test_sphinx_builds.py::test_extended_syntaxes - ModuleNotFoundError: Linkify enabled but not installed.
=== 5 failed, 936 passed, 7 skipped, 67 deselected, 18782 warnings in 5.73s ====
```
and in doing so also breaks every single homeassistant test (which make up the bulk of the rebuild count)
